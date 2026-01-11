// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:d_s_e_trucks_driver/custom_code/video_preview.dart';

// Set your widget name, define your parameter, and then add the
// boilerplate code using the green button on the right!

import '/auth/custom_auth/auth_util.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../widgets/bottomsheet_for_media/bottomsheet_for_media_widget.dart'
    show BottomsheetForMediaWidget;

import 'dart:async';

class ChatWidget extends StatefulWidget {
  const ChatWidget({
    super.key,
    this.width,
    this.height,
    required this.branchId,
    required this.userId,
  });

  final double? width;
  final double? height;
  final int branchId;
  final String userId;

  @override
  State<ChatWidget> createState() => _ChatWidgetState();
}

class _ChatWidgetState extends State<ChatWidget> {
  late Stream<List<MessagesDataRow>> _messagesStream;
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();
  final List<FFUploadedFile> _attachedFiles = [];
  bool _isSending = false;

  @override
  void initState() {
    super.initState();
    _setupMessagesStream();
  }

  void _setupMessagesStream() {
    // Set up the real-time stream from Supabase
    _messagesStream = Supabase.instance.client
        .from('messages_data')
        .stream(primaryKey: ['id'])
        .eq('user_id', widget.userId)
        .order('created_dt', ascending: true)
        .map((maps) =>
            maps.map((map) => MessagesDataTable().createRow(map)).toList());
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    // A small delay ensures the list has rendered before we scroll.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _sendMessage() async {
    final messageText = _messageController.text.trim();
    if (messageText.isEmpty && _attachedFiles.isEmpty) {
      return; // Don't send empty messages
    }

    setState(() => _isSending = true);

    try {
      List<String>? attachmentUrls;

      // 1. Upload attachments if any
      if (_attachedFiles.isNotEmpty) {
        // NOTE: This uses your existing custom action `insertImgSupabase`.
        // Ensure it's correctly set up to handle a list of FFUploadedFile.
        attachmentUrls = await actions.insertImgSupabase(
          widget.userId,
          _attachedFiles,
        );
      }

      // 2. Insert the message row into Supabase
      await actions.insertMsgSupabase(
        widget.userId,
        widget.branchId.toString(),
        messageText,
        attachmentUrls,
      );

      // 3. Clear the input fields after successful send
      _messageController.clear();
      setState(() {
        _attachedFiles.clear();
      });
    } catch (e) {
      // Handle error (e.g., show a snackbar)
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to send message: $e')),
      );
    } finally {
      setState(() => _isSending = false);
    }
  }

  Future<void> _pickImages() async {
    final selectedFiles = await selectFiles(multiFile: true);
    if (selectedFiles != null) {
      setState(() {
        _attachedFiles.addAll(selectedFiles.map((m) => FFUploadedFile(
              name: m.storagePath.split('/').last,
              bytes: m.bytes,
            )));
      });
    }
  }

  Future<void> _pickFromCamera() async {
    final result = await showModalBottomSheet<FFUploadedFile?>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Padding(
        padding: MediaQuery.of(context).viewInsets,
        child: BottomsheetForMediaWidget(),
      ),
    );

    if (result != null) {
      setState(() {
        _attachedFiles.add(result);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>(); // To access FlutterFlowTheme, etc.

    return Container(
      width: widget.width,
      height: widget.height,
      child: Column(
        children: [
          // Chat Messages Area
          Expanded(
            child: StreamBuilder<List<MessagesDataRow>>(
              stream: _messagesStream,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting &&
                    !snapshot.hasData) {
                  return Center(
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                          FlutterFlowTheme.of(context).primary),
                    ),
                  );
                }
                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }
                final messages = snapshot.data ?? [];
                if (messages.isEmpty) {
                  return Center(
                    child: Text(
                      'No messages yet. Start the conversation!',
                      style: FlutterFlowTheme.of(context).labelMedium,
                    ),
                  );
                }

                _scrollToBottom();

                return ListView.builder(
                  controller: _scrollController,
                  padding:
                      EdgeInsets.symmetric(vertical: 16.0, horizontal: 8.0),
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final message = messages[index];
                    final isSentByUser = message.sender == 'USER';
                    return _buildMessageBubble(context, message, isSentByUser);
                  },
                );
              },
            ),
          ),

          // Attachment Preview Area
          if (_attachedFiles.isNotEmpty) _buildAttachmentPreview(),

          // Input Area
          _buildInputArea(context),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(
      BuildContext context, MessagesDataRow message, bool isSentByUser) {
    final alignment =
        isSentByUser ? CrossAxisAlignment.end : CrossAxisAlignment.start;
    final bubbleColor = isSentByUser
        ? FlutterFlowTheme.of(context).primary
        : FlutterFlowTheme.of(context).alternate;
    final textColor = FlutterFlowTheme.of(context).info;

    return Container(
      padding: EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment:
            isSentByUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          Flexible(
            child: Container(
              constraints: BoxConstraints(
                  maxWidth: MediaQuery.of(context).size.width * 0.7),
              padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
              decoration: BoxDecoration(
                color: bubbleColor,
                borderRadius: BorderRadius.circular(16.0),
              ),
              child: Column(
                crossAxisAlignment: alignment,
                children: [
                  // Show attachments if they exist
                  if (message.attachments != null &&
                      message.attachments!.isNotEmpty)
                    _buildMessageAttachments(context, message.attachments!),

                  // Show message text if it exists
                  if (message.message != null && message.message!.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 4.0),
                      child: Text(
                        message.message!,
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'Inter',
                              color: textColor,
                              letterSpacing: 0.0,
                              lineHeight: 1.5,
                            ),
                      ),
                    ),

                  SizedBox(height: 4.0),
                  Text(
                    dateTimeFormat('Hm', message.createdDt!),
                    style: FlutterFlowTheme.of(context).bodySmall.override(
                          fontFamily: 'Inter',
                          color: textColor.withOpacity(0.8),
                          letterSpacing: 0.0,
                        ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageAttachments(
      BuildContext context, List<dynamic> attachments) {
    return Column(
      children: attachments.map((url) {
        String videoString = url.toString().toLowerCase();
        bool isVideo =
            videoString.contains('.mp4') || videoString.contains('.MOV');
        return Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12.0),
            child: isVideo
                ? VideoPreview(
                    height: 200, width: 200, videoPath: url.toString())
                // Container(
                //     height: 200,
                //     width: 200,
                //     color: FlutterFlowTheme.of(context).secondaryBackground,
                //     child: Icon(Icons.video_file, size: 100))
                : CachedNetworkImage(
                    imageUrl: url.toString(),
                    width: 200,
                    height: 200,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      width: 200,
                      height: 150,
                      color: FlutterFlowTheme.of(context).secondaryBackground,
                      child: Center(child: CircularProgressIndicator()),
                    ),
                    errorWidget: (context, url, error) => Icon(Icons.error),
                  ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildAttachmentPreview() {
    return Container(
      height: 85,
      padding: EdgeInsets.all(8.0),
      color: FlutterFlowTheme.of(context).secondaryBackground,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _attachedFiles.length,
        itemBuilder: (context, index) {
          final file = _attachedFiles[index];
          String fileUrl = file.toString().toLowerCase();
          // print('fileurl is $fileUrl');
          bool isVideo = fileUrl.contains('.mp4') || fileUrl.contains('.MOV');
          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: Stack(
              alignment: Alignment.topRight,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: isVideo
                      ? Container(
                          height: 70,
                          width: 70,
                          child: Icon(Icons.video_collection))
                      : Image.memory(
                          file.bytes ?? Uint8List(0),
                          width: 70,
                          height: 70,
                          fit: BoxFit.cover,
                        ),
                ),
                GestureDetector(
                  onTap: () {
                    setState(() => _attachedFiles.removeAt(index));
                  },
                  child: Container(
                    margin: EdgeInsets.all(2),
                    padding: EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.close, color: Colors.white, size: 14),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInputArea(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 60),
      padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 12.0),
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).primaryBackground,
        border: Border(
          top: BorderSide(
              color: FlutterFlowTheme.of(context).alternate, width: 1.0),
        ),
      ),
      child: SafeArea(
        child: Row(
          children: [
            // Gallery Icon
            FlutterFlowIconButton(
              borderColor: Colors.transparent,
              borderRadius: 30,
              buttonSize: 44,
              icon: Icon(Icons.photo_library_outlined,
                  color: FlutterFlowTheme.of(context).secondaryText, size: 22),
              onPressed: _pickImages,
            ),
            // Camera Icon
            FlutterFlowIconButton(
              borderColor: Colors.transparent,
              borderRadius: 30,
              buttonSize: 44,
              icon: Icon(Icons.camera_alt_outlined,
                  color: FlutterFlowTheme.of(context).secondaryText, size: 22),
              onPressed: _pickFromCamera,
            ),
            // Text Field
            Expanded(
              child: TextFormField(
                controller: _messageController,
                decoration: InputDecoration(
                  hintText: 'Type a message...',
                  hintStyle: FlutterFlowTheme.of(context).labelMedium,
                  filled: true,
                  fillColor: FlutterFlowTheme.of(context).secondaryBackground,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide.none,
                  ),
                ),
                style: FlutterFlowTheme.of(context).bodyMedium,
              ),
            ),
            SizedBox(width: 8.0),
            // Send Button
            FlutterFlowIconButton(
              borderColor: Colors.transparent,
              borderRadius: 30,
              buttonSize: 48,
              fillColor: FlutterFlowTheme.of(context).primary,
              icon: Icon(
                Icons.send_rounded,
                color: FlutterFlowTheme.of(context).info,
                size: 24,
              ),
              showLoadingIndicator: true,
              onPressed: _isSending
                  ? null
                  : () async {
                      setState(() => _isSending = true);
                      try {
                        await _sendMessage();
                      } finally {
                        if (mounted) {
                          setState(() => _isSending = false);
                        }
                      }
                    },
            ),
          ],
        ),
      ),
    );
  }
}

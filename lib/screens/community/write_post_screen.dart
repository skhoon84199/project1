import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/app_state.dart';
import '../../services/post_service.dart';

class WritePostScreen extends StatefulWidget {
  final String? initialCategory;

  const WritePostScreen({super.key, this.initialCategory});

  @override
  State<WritePostScreen> createState() => _WritePostScreenState();
}

class _WritePostScreenState extends State<WritePostScreen> {
  final _textController = TextEditingController();
  String? _selectedCategory;

  // 모바일/웹 이미지
  File? _imageFile; // 모바일
  Uint8List? _webImageBytes; // 웹 이미지 bytes
  String? _webFileName;

  bool _isSaving = false;

  final picker = ImagePicker();
  final postService = PostService();

  final _categories = const [
    {'id': 'life', 'label': '일상/고민'},
    {'id': 'housing', 'label': '주거'},
    {'id': 'job', 'label': '취업/교육'},
    {'id': 'support', 'label': '지원금'},
    {'id': 'free', 'label': '자유'},
  ];

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategory ?? 'life';
  }

  Future<void> _pickImage() async {
    final picked = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
      maxWidth: 1200,
    );

    if (picked == null) return;

    // 웹
    if (kIsWeb) {
      final bytes = await picked.readAsBytes();
      setState(() {
        _webImageBytes = bytes;
        _webFileName = picked.name;
      });
    } else {
      // 모바일
      setState(() {
        _imageFile = File(picked.path);
      });
    }
  }

  Future<void> _save() async {
    final app = context.read<AppState>();
    final user = app.currentUser;

    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("사용자 정보가 없습니다.")),
      );
      return;
    }

    final text = _textController.text.trim();
    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("내용을 입력해주세요.")),
      );
      return;
    }

    setState(() => _isSaving = true);

    try {
      await postService.createPost(
        category: _selectedCategory!,
        text: text,
        user: user,
        imageFile: _imageFile,
        webImage: _webImageBytes,
        webFileName: _webFileName,
      );

      if (!mounted) return;
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("작성 중 오류 발생: $e")),
      );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("글쓰기"),
        actions: [
          TextButton(
            onPressed: _isSaving ? null : _save,
            child: _isSaving
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text("등록"),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 카테고리 선택
          const Text(
            "카테고리",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),

          Wrap(
            spacing: 8,
            children: _categories.map((c) {
              final id = c['id']!;
              final label = c['label']!;
              final selected = _selectedCategory == id;

              return ChoiceChip(
                label: Text(label),
                selected: selected,
                onSelected: (_) {
                  setState(() => _selectedCategory = id);
                },
              );
            }).toList(),
          ),

          const SizedBox(height: 20),

          // 텍스트 작성
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: TextField(
              controller: _textController,
              maxLines: 8,
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: "편하게 이야기를 남겨주세요.\n\n(예: 오늘 있었던 일, 고민, 경험, 팁 등)",
              ),
            ),
          ),

          const SizedBox(height: 16),

          // 이미지 미리보기
          if (_webImageBytes != null || _imageFile != null) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: kIsWeb
                  ? Image.memory(_webImageBytes!,
                      height: 220, fit: BoxFit.cover)
                  : Image.file(_imageFile!, height: 220, fit: BoxFit.cover),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  setState(() {
                    _webImageBytes = null;
                    _webFileName = null;
                    _imageFile = null;
                  });
                },
                child: const Text("사진 삭제"),
              ),
            ),
          ],

          const SizedBox(height: 8),

          // 이미지 선택 버튼
          Row(
            children: [
              OutlinedButton.icon(
                onPressed: _pickImage,
                icon: const Icon(Icons.photo_outlined),
                label: const Text("앨범에서 선택"),
              ),
            ],
          ),

          const SizedBox(height: 12),
          const Text(
            "※ 얼굴이 완전히 드러나는 사진, 다른 사람의 개인정보가 포함된 사진은 올리지 않는 것이 좋아요.",
            style: TextStyle(fontSize: 12, color: Color(0xFF9CA3AF)),
          ),
        ],
      ),
    );
  }
}

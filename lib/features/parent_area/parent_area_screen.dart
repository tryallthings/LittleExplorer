import 'package:flutter/material.dart';

class ParentAreaScreen extends StatefulWidget {
  const ParentAreaScreen({super.key});
  @override
  State<ParentAreaScreen> createState() => _ParentAreaScreenState();
}

class _ParentAreaScreenState extends State<ParentAreaScreen> {
  bool sound = true;
  bool narration = true;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Khu vực người chăm sóc')),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        SwitchListTile(
          title: const Text('Âm thanh'),
          value: sound,
          onChanged: (v) => setState(() => sound = v),
        ),
        SwitchListTile(
          title: const Text('Lời kể'),
          value: narration,
          onChanged: (v) => setState(() => narration = v),
        ),
        const ListTile(
          title: Text('Thời lượng phiên'),
          subtitle: Text('Thay đổi áp dụng cho phiên tiếp theo'),
        ),
        const ListTile(
          title: Text('Lịch sử hoạt động'),
          subtitle: Text('Chỉ hiển thị mô tả, không có điểm số'),
        ),
        OutlinedButton(
          onPressed: () {},
          child: const Text('Đặt lại dữ liệu cục bộ'),
        ),
      ],
    ),
  );
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:proapiaqavia/presentation/cubit/post_cubit.dart';
import 'package:proapiaqavia/presentation/cubit/post_state.dart';
import 'package:proapiaqavia/presentation/view/widget/loading_widget.dart';
import 'package:proapiaqavia/presentation/view/widget/post_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PostCubit>().fetchPosts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('المشاركات'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<PostCubit>().fetchPosts();
            },
          ),
        ],
      ),
      body: BlocConsumer<PostCubit, PostState>(
        listener: (context, state) {
          if (state is PostError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is PostLoading) {
            return const LoadingWidget();
          } else if (state is PostLoaded) {
            if (state.posts.isEmpty) {
              return const Center(child: Text('لا توجد مشاركات لعرضها'));
            }
            return RefreshIndicator(
              onRefresh: () async {
                context.read<PostCubit>().fetchPosts();
              },
              child: ListView.builder(
                itemCount: state.posts.length,
                itemBuilder: (context, index) {
                  return PostItem(post: state.posts[index]);
                },
              ),
            );
          } else {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.list, size: 64),
                  SizedBox(height: 16),
                  Text('اضغط على زر التحديث لتحميل البيانات'),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}

// lib/features/home/ui/home_split_page.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../projects/ui/projects_body.dart';
import '../../contact/ui/contact_form.dart';
import '../../blogs/ui/blogs_body.dart';
import '../../blogs/ui/blog_form.dart'; // Yeni blog üçün modal

const kDesktop = 1000.0;
const kTablet  = 600.0;

class HomeSplitPage extends StatelessWidget {
  const HomeSplitPage({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final w = c.maxWidth;

        // ================= DESKTOP (>=1000) =================
        if (w >= kDesktop) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('Portfolio'),
              actions: [
                IconButton(
                  tooltip: 'Blogs',
                  icon: const Icon(Icons.notes_outlined),
                  onPressed: () => context.push('/blogs'),
                ),
                IconButton(
                  tooltip: 'Users',
                  icon: const Icon(Icons.people_alt_outlined),
                  onPressed: () => context.push('/users'),
                ),
              ],
            ),
            body: Row(
              children: [
                const Expanded(child: ProjectsBody()), // Sol sütun
                const VerticalDivider(width: 1),

                // Orta: Blogs + (+) düyməsi
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 16, 8, 8),
                        child: Row(
                          children: [
                            const Text(
                              'Blogs',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const Spacer(),
                            IconButton(
                              tooltip: 'Yeni blog',
                              icon: const Icon(Icons.add_circle_outline),
                              onPressed: () => _openNewBlogSheet(context),
                            ),
                          ],
                        ),
                      ),
                      const Expanded(child: BlogsBody()),
                    ],
                  ),
                ),

                const VerticalDivider(width: 1),

                // Sağ: Contact panel
                SizedBox(
                  width: 380,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: const SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Contact',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 12),
                          ContactForm(),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        // ================= TABLET (600–999) =================
        if (w >= kTablet) {
          return Scaffold(
            appBar: AppBar(title: const Text('Portfolio')),
            body: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Sol blok: Projects
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              _SectionTitle('Projects'),
                              SizedBox(height: 8),
                              ProjectsBody(compact: true),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        // Sağ blok: Blogs (+ düyməsi)
                        Expanded(
                          flex: 2,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const _SectionTitle('Blogs'),
                                  const Spacer(),
                                  IconButton(
                                    tooltip: 'Yeni blog',
                                    icon: const Icon(Icons.add_circle_outline),
                                    onPressed: () => _openNewBlogSheet(context),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              const BlogsBody(compact: true),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SliverToBoxAdapter(child: Divider(height: 1)),
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(16, 12, 16, 24),
                    child: ContactForm(compact: true),
                  ),
                ),
              ],
            ),
          );
        }

        // ================= MOBİL (<600) =================
        return Scaffold(
          appBar: AppBar(
            title: const Text('Portfolio'),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const _SectionTitle('Projects'),
                const SizedBox(height: 8),
                // Yatay scroll kartlar üçün ProjectsBody kompakt
                const ProjectsBody(compact: true, horizontalScroll: true),

                const SizedBox(height: 16),

                // Blogs başlıq + (+) düyməsi
                Row(
                  children: [
                    const _SectionTitle('Blogs'),
                    const Spacer(),
                    IconButton(
                      tooltip: 'Yeni blog',
                      icon: const Icon(Icons.add_circle_outline),
                      onPressed: () => _openNewBlogSheet(context),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const BlogsBody(compact: true, embeddedList: true),

                const SizedBox(height: 16),
                const _SectionTitle('Contact'),
                const SizedBox(height: 8),
                const ContactForm(compact: true),
              ],
            ),
          ),
        );
      },
    );
  }

  // Yeni blog üçün bottom sheet
  static Future<void> _openNewBlogSheet(BuildContext context) async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: const SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: BlogForm(),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context)
          .textTheme
          .titleLarge
          ?.copyWith(fontWeight: FontWeight.w600),
    );
  }
}

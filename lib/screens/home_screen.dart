import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/constants/app_constants.dart';
import '../cubit/popular_people_cubit.dart';
import '../cubit/popular_people_state.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  final String email;

  const HomeScreen({
    super.key,
    required this.email,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PopularPeopleCubit>().loadPopularPeople();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.email,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          IconButton(
            tooltip: 'Profile',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => ProfileScreen(
                    email: widget.email,
                  ),
                ),
              );
            },
            icon: const Icon(Icons.person_outline),
          ),
        ],
      ),
      body: BlocBuilder<PopularPeopleCubit, PopularPeopleState>(
        builder: (context, state) {
          if (state is PopularPeopleInitial) {
            return const Center(
              child: Text('Loading...'),
            );
          }

          if (state is PopularPeopleLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is PopularPeopleFailure) {
            return _ErrorView(
              message: state.message,
              onRetry: () {
                context
                    .read<PopularPeopleCubit>()
                    .loadPopularPeople();
              },
            );
          }

          if (state is PopularPeopleSuccess) {
            return RefreshIndicator(
              onRefresh: () {
                return context
                    .read<PopularPeopleCubit>()
                    .loadPopularPeople();
              },
              child: ListView.separated(
                padding: const EdgeInsets.all(16),
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount: state.data.results.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final person = state.data.results[index];

                  return _PersonCard(
                    name: person.name,
                    department:
                        person.knownForDepartment ?? 'Unknown',
                    popularity: person.popularity,
                    profilePath: person.profilePath,
                  );
                },
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class _PersonCard extends StatelessWidget {
  final String name;
  final String department;
  final double popularity;
  final String? profilePath;

  const _PersonCard({
    required this.name,
    required this.department,
    required this.popularity,
    required this.profilePath,
  });

  @override
  Widget build(BuildContext context) {
    final imageUrl = profilePath == null
        ? null
        : '${AppConstants.imageBaseUrl}$profilePath';

    return Card(
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            SizedBox(
              width: 82,
              height: 100,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: imageUrl == null
                    ? Container(
                        color: Colors.orange.shade100,
                        child: const Icon(
                          Icons.person,
                          size: 40,
                          color: Colors.orange,
                        ),
                      )
                    : Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) {
                          return Container(
                            color: Colors.orange.shade100,
                            child: const Icon(
                              Icons.person,
                              size: 40,
                              color: Colors.orange,
                            ),
                          );
                        },
                        loadingBuilder:
                            (context, child, progress) {
                          if (progress == null) {
                            return child;
                          }

                          return Container(
                            color: Colors.grey.shade100,
                            child: const Center(
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    department,
                    style: TextStyle(
                      color: Colors.grey.shade600,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        color: Colors.amber,
                        size: 21,
                      ),

                      const SizedBox(width: 4),

                      Text(
                        popularity.toStringAsFixed(1),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorView({
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 60,
              color: Colors.redAccent,
            ),

            const SizedBox(height: 16),

            const Text(
              'Something went wrong',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey.shade700,
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: onRetry,
              child: const Text('Try Again'),
            ),
          ],
        ),
      ),
    );
  }
}
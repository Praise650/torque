import 'package:flutter_test/flutter_test.dart';

import 'test_db.dart';

void main() {
  late var env = openTestRepos();
  setUp(() => env = openTestRepos());
  tearDown(() => env.db.close());

  test('saving, unsaving and saving twice', () async {
    final guides = env.repos.guides;
    expect(await guides.watchSavedIds().first, isEmpty);

    await guides.setSaved('g-oil', true);
    await guides.setSaved('g-oil', true); // already saved: no error, still one
    await guides.setSaved('g-brakes', true);
    expect(await guides.watchSavedIds().first, {'g-oil', 'g-brakes'});

    await guides.setSaved('g-oil', false);
    await guides.setSaved('never-saved', false);
    expect(await guides.watchSavedIds().first, {'g-brakes'});
  });

  test('the stream follows changes', () async {
    final seen = <Set<String>>[];
    final sub = env.repos.guides.watchSavedIds().listen(seen.add);
    await Future<void>.delayed(Duration.zero);
    await env.repos.guides.setSaved('a', true);
    await Future<void>.delayed(Duration.zero);
    await env.repos.guides.setSaved('a', false);
    await Future<void>.delayed(Duration.zero);
    await sub.cancel();
    expect(seen, [<String>{}, {'a'}, <String>{}]);
  });
}

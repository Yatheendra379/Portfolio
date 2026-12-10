import 'dart:html' as html;
import 'package:flutter/material.dart';

void main() => runApp(const App());
const bg = Color(0xff080a0e),
    panel = Color(0xff11151c),
    lime = Color(0xffcfff5b),
    muted = Color(0xffa8adb6),
    line = Color(0xff2b3038);
void open(String u) => html.window.open(u, '_blank');
const aiRepository = 'https://github.com/Yatheendra379/ZeptoData-AIPlatform';
const cvFilename = 'Yatheendra_Panchumarthi_CV.pdf';

void downloadCv() {
  html.AnchorElement(href: cvFilename)
    ..download = cvFilename
    ..click();
}

class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext c) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Yatheendra Panchumarthi',
    theme: ThemeData.dark().copyWith(
      scaffoldBackgroundColor: bg,
      colorScheme: const ColorScheme.dark(primary: lime),
    ),
    home: const Home(),
  );
}

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> with SingleTickerProviderStateMixin {
  final keys = List.generate(6, (_) => GlobalKey());
  late AnimationController a;
  @override
  void initState() {
    super.initState();
    a = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1700),
    )..forward();
  }

  void go(int i) {
    final c = keys[i].currentContext;
    if (c != null)
      Scrollable.ensureVisible(c, duration: const Duration(milliseconds: 650));
  }

  @override
  Widget build(BuildContext c) => Scaffold(
    body: Stack(
      children: [
        SingleChildScrollView(
          child: Column(
            children: [
              header(),
              hero(),
              projects(),
              experience(),
              skills(),
              capstone(),
              contact(),
            ],
          ),
        ),
        IgnorePointer(
          child: AnimatedBuilder(
            animation: a,
            builder: (c, _) {
              if (a.isCompleted) return const SizedBox();
              final t = a.value;
              return Opacity(
                opacity:
                    (t < .25
                            ? t / .25
                            : t > .72
                            ? (1 - t) / .28
                            : 1.0)
                        .clamp(0.0, 1.0)
                        .toDouble(),
                child: Container(
                  color: bg,
                  alignment: Alignment.center,
                  child: const Logo(big: true),
                ),
              );
            },
          ),
        ),
      ],
    ),
  );
  Widget header() => Container(
    height: 78,
    padding: const EdgeInsets.symmetric(horizontal: 24),
    child: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1180),
        child: Row(
          children: [
            const Logo(),
            const SizedBox(width: 12),
            const Text(
              'Yatheendra Panchumarthi',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
            ),
            const Spacer(),
            if (MediaQuery.sizeOf(context).width > 800)
              for (final x in [
                ('Home', 0),
                ('Work', 1),
                ('Experience', 2),
                ('Skills', 3),
              ])
                TextButton(onPressed: () => go(x.$2), child: Text(x.$1)),
            FilledButton(onPressed: () => go(4), child: const Text('Contact')),
          ],
        ),
      ),
    ),
  );
  Widget hero() {
    final d = MediaQuery.sizeOf(context).width > 900;
    return Section(
      key: keys[0],
      child: Column(
        children: [
          Flex(
            direction: d ? Axis.horizontal : Axis.vertical,
            children: [
              Expanded(
                flex: d ? 11 : 0,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Label('FULL STACK DEVELOPER · AI ENGINEER'),
                    const SizedBox(height: 22),
                    Text(
                      'I engineer products\npeople rely on.',
                      style: TextStyle(
                        fontSize: d ? 68 : 44,
                        height: .98,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -3,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'I’m Yatheendra Panchumarthi—a product-minded engineer building fast, dependable mobile and web experiences across EdTech, energy, healthcare, and commerce.',
                      style: TextStyle(
                        color: muted,
                        fontSize: 19,
                        height: 1.55,
                      ),
                    ),
                    const SizedBox(height: 28),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        FilledButton(
                          onPressed: () => go(1),
                          child: const Text('Explore selected work ↘'),
                        ),
                        OutlinedButton.icon(
                          onPressed: () => go(5),
                          icon: const Icon(
                            Icons.auto_awesome_outlined,
                            size: 19,
                          ),
                          label: const Text('Explore AI work'),
                        ),
                        OutlinedButton.icon(
                          onPressed: downloadCv,
                          icon: const Icon(Icons.download_rounded, size: 19),
                          label: const Text('Download CV'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(width: d ? 55 : 0, height: d ? 0 : 40),
              Expanded(
                flex: d ? 7 : 0,
                child: AspectRatio(
                  aspectRatio: .78,
                  child: Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      border: Border.all(color: lime, width: 2),
                      borderRadius: BorderRadius.circular(250),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(230),
                      child: Image.asset(
                        'assets/yatheendra.png',
                        fit: BoxFit.cover,
                        alignment: const Alignment(0, -.2),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 55),
          Wrap(
            children: [
              for (final x in [
                ('6+', 'years building'),
                ('5K+', 'learners reached'),
                ('60%', 'faster loading'),
                ('45%', 'fewer crashes'),
              ])
                SizedBox(
                  width: d ? 280 : MediaQuery.sizeOf(context).width / 2 - 24,
                  child: Container(
                    padding: const EdgeInsets.all(18),
                    decoration: const BoxDecoration(
                      border: Border(top: BorderSide(color: line)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          x.$1,
                          style: const TextStyle(
                            fontSize: 31,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        Text(x.$2, style: const TextStyle(color: muted)),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget projects() {
    final data = [
      (
        'LearnFromMaps',
        'Cross-platform EdTech, progress tracking and AI workflows.',
        '5,000+',
        'active learners',
      ),
      (
        'Renewable energy monitoring',
        'Built real-time dashboards for 12+ installations and reusable Flutter charting components.',
        '30%',
        'less feature development time',
      ),
      (
        'E-commerce and healthcare systems',
        'Built payment, mapping, and scheduling integrations. Optimized e-commerce page loads.',
        '20%',
        'increase in e-commerce user retention',
      ),
    ];
    return Section(
      key: keys[1],
      border: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Heading(
            '01 · SELECTED WORK',
            'Products engineered for real-world impact.',
          ),
          const SizedBox(height: 35),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              for (final x in data)
                Container(
                  width: MediaQuery.sizeOf(context).width > 900
                      ? 370
                      : MediaQuery.sizeOf(context).width - 48,
                  constraints: const BoxConstraints(minHeight: 320),
                  padding: const EdgeInsets.all(26),
                  decoration: BoxDecoration(
                    color: panel,
                    border: Border.all(color: line),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Label('SELECTED PRODUCT'),
                      const SizedBox(height: 28),
                      Text(
                        x.$1,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        x.$2,
                        style: const TextStyle(color: muted, height: 1.5),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        x.$3,
                        style: const TextStyle(
                          color: lime,
                          fontSize: 44,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Text(x.$4, style: const TextStyle(color: muted)),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget experience() => Section(
    key: keys[2],
    border: true,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Heading(
          '02 · EXPERIENCE',
          '6+ years of shipping, optimizing, and leading.',
        ),
        const SizedBox(height: 30),
        for (final x in [
          (
            'Jan 2024 — Sep 2026',
            'Principal Developer',
            'Heera Edutech Private Limited',
          ),
          (
            'Jan 2023 — Jan 2024',
            'Senior Software Developer',
            'BitsSens Technologies',
          ),
          (
            'Jul 2021 — Dec 2022',
            'Software Engineer',
            'Irax Tech Private Limited',
          ),
          (
            'Oct 2018 — Dec 2019',
            'Software Engineer Trainee',
            'Shandy Systems Private Limited',
          ),
        ])
          ListTile(
            contentPadding: const EdgeInsets.symmetric(vertical: 14),
            title: Text(
              x.$2,
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
            subtitle: Text(x.$3, style: const TextStyle(color: lime)),
            trailing: Text(x.$1, style: const TextStyle(color: muted)),
          ),
      ],
    ),
  );
  Widget skills() => Section(
    key: keys[3],
    border: true,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Heading('03 · CAPABILITIES', 'From interface to infrastructure.'),
        const SizedBox(height: 30),
        for (final x in [
          (
            'Front End',
            'Flutter, Dart, Android, iOS, React.js, JavaScript, TypeScript, GetX, BLoC',
          ),
          (
            'Backend & data',
            'Java, .NET, Node.js, REST APIs, Firebase, SQL, SQLite, Drift ORM',
          ),
          ('Cloud platforms', 'AWS, Microsoft Azure, GCP'),
          (
            'AI & automation',
            'Python, FastAPI, Claude Code, LangGraph, Semantic Kernel, AutoGen, Microsoft Agent Framework, MCP, RAG, Chroma, workflow automation, prompt engineering, Custom GPTs',
          ),
          (
            'Engineering',
            'Architecture, performance, CI/CD, Agile, mentorship',
          ),
        ])
          ListTile(
            contentPadding: const EdgeInsets.symmetric(vertical: 12),
            title: Text(
              x.$1,
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
            subtitle: Text(x.$2, style: const TextStyle(color: muted)),
          ),
      ],
    ),
  );
  Widget capstone() => Section(
    key: keys[5],
    border: true,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Heading('AI ENGINEERING', 'AI agents and retrieval systems'),
        const SizedBox(height: 28),
        aiCard(
          'Dynamic Multi-Modal Personalization System',
          'Built a concurrent FastAPI service with Llama via Ollama for text, SDXL Turbo for images, and brand-document RAG for a consistent voice. Added caching, deadline-based fallbacks, structured logs, Prometheus metrics, and automated failure and concurrency tests. The Firebase demo runs in fallback mode while live model hosting is pending.',
          problem:
              'Generate personalized marketing text and images from customer behavior profiles, with a target of under three seconds per request.',
          actions: projectLinks(
            'https://github.com/Yatheendra379/dynamic-multimodal-personalization',
            'https://multimodal-personalization-379.web.app/',
          ),
        ),
        const SizedBox(height: 16),
        aiCard(
          'Autonomous Multi-Agent Research & Decision System',
          'Built a FastAPI service with four specialized agents running local Llama models via Ollama. Combined BM25, neural embeddings, and reranking with persistent memory, citation validation, evidence checks, human approval, retries, and observability. Passed 14 automated tests and demonstrated multi-source research in 14.5 seconds.',
          problem:
              'Research complex topics across multiple sources, assess evidence reliability, and produce a cited decision report within a 30-second target.',
          actions: projectLinks(
            'https://github.com/Yatheendra379/autonomous-research-decision-system',
            'https://research-decision-y379.web.app/',
          ),
        ),
        const SizedBox(height: 16),
        aiCard(
          'Production AI agents',
          'Built and deployed agents with Python, FastAPI, Semantic Kernel, AutoGen, and Vue.js. Integrated MCP tools, deterministic validation, and human approval before write operations. Used Claude Code for refactoring, debugging, and test development.',
        ),
        const SizedBox(height: 16),
        aiCard(
          'LLM workflow automation at LearnFromMaps',
          'Integrated LLM workflows and Custom GPTs into content operations, cutting production turnaround time by 40%.',
        ),
        const SizedBox(height: 16),
        aiCard(
          'Zepto Data & AI Platform',
          'An educational AI/ML capstone with a policy-retrieval assistant built using LangGraph, MiniLM embeddings, Chroma, and FastAPI. It includes validated Python ETL, six SQL reports, automated tests, and a reproducible mock-LLM baseline.',
          actions: [
            OutlinedButton(
              onPressed: () => open(aiRepository),
              child: const Text('View on GitHub ↗'),
            ),
          ],
        ),
      ],
    ),
  );

  List<Widget> projectLinks(String repository, String demo) => [
    OutlinedButton(
      onPressed: () => open(repository),
      child: const Text('View on GitHub ↗'),
    ),
    FilledButton(onPressed: () => open(demo), child: const Text('Open demo ↗')),
  ];

  Widget aiCard(
    String title,
    String description, {
    String? problem,
    List<Widget> actions = const [],
  }) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(24),
    decoration: BoxDecoration(
      color: panel,
      border: Border.all(color: line),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 10),
        if (problem != null) ...[
          const Label('PROBLEM STATEMENT'),
          const SizedBox(height: 6),
          Text(
            problem,
            style: const TextStyle(color: muted, fontSize: 16, height: 1.55),
          ),
          const SizedBox(height: 16),
          const Label('WHAT I BUILT'),
          const SizedBox(height: 6),
        ],
        Text(
          description,
          style: const TextStyle(color: muted, fontSize: 16, height: 1.55),
        ),
        if (actions.isNotEmpty) ...[
          const SizedBox(height: 20),
          Wrap(spacing: 12, runSpacing: 12, children: actions),
        ],
      ],
    ),
  );
  Widget contact() => Section(
    key: keys[4],
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Label('AVAILABLE FOR IMPACTFUL WORK'),
        const SizedBox(height: 18),
        const Text(
          'Let’s build something\npeople rely on.',
          style: TextStyle(
            fontSize: 50,
            height: .98,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 12,
          children: [
            FilledButton(
              onPressed: () => open('mailto:yatheendra97@gmail.com'),
              child: const Text('yatheendra97@gmail.com ↗'),
            ),
            OutlinedButton(
              onPressed: () => open('https://github.com/Yatheendra379'),
              child: const Text('GitHub ↗'),
            ),
          ],
        ),
        const SizedBox(height: 55),
        const Divider(color: line),
        const Text(
          '© 2026 Yatheendra Panchumarthi',
          style: TextStyle(color: muted),
        ),
      ],
    ),
  );
}

class Logo extends StatelessWidget {
  const Logo({super.key, this.big = false});
  final bool big;
  @override
  Widget build(BuildContext c) {
    final s = big ? 126.0 : 42.0;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: s,
          height: s,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border.all(color: lime, width: 2),
            borderRadius: BorderRadius.circular(s * .27),
          ),
          child: Text(
            'YP',
            style: TextStyle(
              color: lime,
              fontSize: s * .38,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        if (big) ...[
          const SizedBox(height: 18),
          const Text(
            'YATHEENDRA PANCHUMARTHI',
            style: TextStyle(color: muted, letterSpacing: 4),
          ),
        ],
      ],
    );
  }
}

class Section extends StatelessWidget {
  const Section({super.key, required this.child, this.border = false});
  final Widget child;
  final bool border;
  @override
  Widget build(BuildContext c) => Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 86),
    decoration: BoxDecoration(
      border: border ? const Border(top: BorderSide(color: line)) : null,
    ),
    child: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1180),
        child: child,
      ),
    ),
  );
}

class Label extends StatelessWidget {
  const Label(this.t, {super.key});
  final String t;
  @override
  Widget build(BuildContext c) => Text(
    t,
    style: const TextStyle(
      color: lime,
      fontSize: 12,
      fontWeight: FontWeight.w800,
      letterSpacing: 1.4,
    ),
  );
}

class Heading extends StatelessWidget {
  const Heading(this.k, this.t, {super.key});
  final String k, t;
  @override
  Widget build(BuildContext c) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Label(k),
      const SizedBox(height: 16),
      Text(
        t,
        style: const TextStyle(
          fontSize: 44,
          fontWeight: FontWeight.w900,
          letterSpacing: -2,
        ),
      ),
    ],
  );
}

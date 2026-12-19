import 'package:flutter/material.dart';

const _orange = Color(0xFFFF5428);
const _bg = Color(0xFF0D0E11);
const _surface = Color(0xFF17181D);
const _muted = Color(0xFF9A9BA4);

class AcademyDemoDashboard extends StatefulWidget {
  const AcademyDemoDashboard({super.key, required this.onSignOut});

  final VoidCallback onSignOut;

  @override
  State<AcademyDemoDashboard> createState() => _AcademyDemoDashboardState();
}

class _AcademyDemoDashboardState extends State<AcademyDemoDashboard> {
  int _section = 0;
  int _period = 0;
  String _unit = 'Toda a rede';
  String? _selectedStudent;
  bool _pactoChecked = false;
  int _syncCount = 0;

  static const _sections = [
    'Visão geral',
    'Alunos',
    'Equipe',
    'Aulas e vagas',
    'Treinos',
    'Pacto e retenção',
  ];
  static const _students = [
    ('Marina Costa', 'Unidade Centro', '92%', 'Hoje, 07:42', 'Em dia'),
    ('Rafael Mendes', 'Unidade Centro', '84%', 'Hoje, 06:18', 'Em dia'),
    ('Bruna Oliveira', 'Unidade Jardim', '71%', 'Ontem, 19:05', 'Atenção'),
    ('Lucas Ferreira', 'Unidade Jardim', '65%', 'Ontem, 18:31', 'Atenção'),
    ('Camila Santos', 'Unidade Centro', '43%', 'Há 5 dias', 'Inativo'),
  ];
  static const _classes = [
    ('06:00', 'Spinning', 'Paula Nunes', 18, 20, 'Unidade Centro'),
    ('07:00', 'Musculação em grupo', 'Diego Rocha', 12, 16, 'Unidade Centro'),
    ('18:00', 'Hyrox', 'Marcos Lima', 16, 16, 'Unidade Jardim'),
    ('19:00', 'Yoga', 'Aline Prado', 9, 14, 'Unidade Centro'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 960;
          return Row(
            children: [
              if (wide) _sideNavigation(),
              Expanded(
                child: Column(
                  children: [
                    _topBar(wide),
                    if (!wide) _mobileNavigation(),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: EdgeInsets.fromLTRB(
                          wide ? 34 : 18,
                          22,
                          wide ? 34 : 18,
                          40,
                        ),
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 1280),
                            child: _page(),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _sideNavigation() => Container(
    width: 250,
    decoration: const BoxDecoration(
      color: Color(0xFF121317),
      border: Border(right: BorderSide(color: Color(0xFF292A30))),
    ),
    child: SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    'assets/branding/biotech_academia_logo.jpg',
                    width: 48,
                    height: 48,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'BioTech\nAcademia',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      height: 1.1,
                    ),
                  ),
                ),
              ],
            ),
          ),
          for (var i = 0; i < _sections.length; i++)
            _navItem(i, compact: false),
          const Spacer(),
          const Padding(
            padding: EdgeInsets.all(18),
            child: Text(
              'GESTÃO DE ACADEMIA\nPowered by Alpha Titan',
              style: TextStyle(color: _muted, fontSize: 11, height: 1.7),
            ),
          ),
        ],
      ),
    ),
  );

  Widget _topBar(bool wide) => SafeArea(
    bottom: false,
    child: Container(
      height: 72,
      padding: EdgeInsets.symmetric(horizontal: wide ? 34 : 18),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFF292A30))),
      ),
      child: Row(
        children: [
          if (!wide) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                'assets/branding/biotech_academia_logo.jpg',
                width: 34,
                height: 34,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 10),
          ],
          Expanded(
            child: Text(
              _sections[_section],
              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
            decoration: BoxDecoration(
              color: const Color(0xFF382017),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: _orange.withValues(alpha: .55)),
            ),
            child: const Text(
              'DEMONSTRAÇÃO · DADOS SIMULADOS',
              style: TextStyle(
                color: _orange,
                fontSize: 10,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          if (wide) ...[
            const SizedBox(width: 18),
            const CircleAvatar(
              backgroundColor: Color(0xFF292A30),
              child: Icon(Icons.person_outline, color: Colors.white70),
            ),
          ],
          const SizedBox(width: 8),
          IconButton(
            tooltip: 'Sair do painel',
            onPressed: widget.onSignOut,
            icon: const Icon(Icons.logout, color: _muted),
          ),
        ],
      ),
    ),
  );

  Widget _mobileNavigation() => SizedBox(
    height: 57,
    child: ListView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      children: [
        for (var i = 0; i < _sections.length; i++) _navItem(i, compact: true),
      ],
    ),
  );

  Widget _navItem(int index, {required bool compact}) {
    final selected = _section == index;
    const icons = [
      Icons.dashboard_outlined,
      Icons.groups_outlined,
      Icons.badge_outlined,
      Icons.event_available_outlined,
      Icons.fitness_center,
      Icons.insights_outlined,
    ];
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 4 : 10,
        vertical: compact ? 6 : 4,
      ),
      child: compact
          ? TextButton.icon(
              onPressed: () => setState(() {
                _section = index;
                _selectedStudent = null;
              }),
              icon: Icon(icons[index], size: 17),
              label: Text(_sections[index]),
              style: TextButton.styleFrom(
                foregroundColor: selected ? _orange : _muted,
                backgroundColor: selected
                    ? const Color(0xFF382017)
                    : Colors.transparent,
              ),
            )
          : ListTile(
              selected: selected,
              selectedTileColor: const Color(0xFF382017),
              leading: Icon(icons[index], color: selected ? _orange : _muted),
              title: Text(
                _sections[index],
                style: TextStyle(
                  color: selected ? Colors.white : _muted,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              onTap: () => setState(() {
                _section = index;
                _selectedStudent = null;
              }),
            ),
    );
  }

  Widget _page() => switch (_section) {
    0 => _overview(),
    1 => _studentsPage(),
    2 => _teamPage(),
    3 => _classesPage(),
    4 => _workoutsPage(),
    _ => _pactoPage(),
  };

  Widget _overview() {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final width = screenWidth >= 960
        ? screenWidth - 318
        : screenWidth < 320
        ? 375.0
        : screenWidth - 36;
    final columns = width >= 1200
        ? 4
        : width >= 680
        ? 2
        : 1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Bom dia, equipe BioTech',
                    style: TextStyle(color: _muted),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Acompanhe sua academia',
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800),
                  ),
                ],
              ),
            ),
            _unitPicker(),
          ],
        ),
        const SizedBox(height: 22),
        Wrap(
          spacing: 14,
          runSpacing: 14,
          children: [
            _metric(
              'Alunos ativos',
              '428',
              '+ 6,4% no mês',
              Icons.groups_2_outlined,
              width,
              columns,
            ),
            _metric(
              'Aderência aos treinos',
              '76%',
              'últimos 7 dias',
              Icons.trending_up,
              width,
              columns,
            ),
            _metric(
              'Treinos concluídos',
              '324',
              'esta semana',
              Icons.check_circle_outline,
              width,
              columns,
            ),
            _metric(
              'Aulas com vagas',
              '18',
              '4 lotadas hoje',
              Icons.event_available,
              width,
              columns,
            ),
          ],
        ),
        const SizedBox(height: 20),
        _responsivePair(_adherenceCard(), _classesOccupancyCard(), width),
        const SizedBox(height: 16),
        _responsivePair(_peakHoursCard(), _attentionCard(), width),
        const SizedBox(height: 16),
        _retentionPreview(),
        const SizedBox(height: 20),
        _sectionTitle(
          'Acompanhamento da equipe',
          'Professores, alunos e rotinas da rede',
        ),
        const SizedBox(height: 12),
        _teamHighlights(),
      ],
    );
  }

  Widget _unitPicker() => PopupMenuButton<String>(
    initialValue: _unit,
    onSelected: (value) => setState(() => _unit = value),
    itemBuilder: (_) => [
      'Toda a rede',
      'Unidade Centro',
      'Unidade Jardim',
    ].map((e) => PopupMenuItem(value: e, child: Text(e))).toList(),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: const Color(0xFF313239)),
      ),
      child: Row(
        children: [
          const Icon(Icons.location_on_outlined, color: _orange, size: 18),
          const SizedBox(width: 7),
          Text(_unit),
          const Icon(Icons.expand_more),
        ],
      ),
    ),
  );

  Widget _metric(
    String label,
    String value,
    String caption,
    IconData icon,
    double width,
    int columns,
  ) => SizedBox(
    width: (width - (columns - 1) * 14) / columns,
    child: _card(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: _orange, size: 19),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(color: _muted, fontSize: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: 13),
          Text(
            value,
            style: const TextStyle(fontSize: 27, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(caption, style: const TextStyle(color: _muted, fontSize: 11)),
        ],
      ),
    ),
  );

  Widget _adherenceCard() => _card(
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _cardHeader(
          'Aderência aos treinos',
          'Alunos com ao menos um treino concluído no período',
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 7,
          children: ['7 dias', '30 dias', '90 dias']
              .asMap()
              .entries
              .map(
                (e) => ChoiceChip(
                  label: Text(e.value),
                  selected: _period == e.key,
                  onSelected: (_) => setState(() => _period = e.key),
                  selectedColor: _orange,
                  backgroundColor: const Color(0xFF23242A),
                  labelStyle: TextStyle(
                    color: _period == e.key ? Colors.black : Colors.white70,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 20),
        SizedBox(
          height: 190,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (final item in const [
                ('Seg', .62),
                ('Ter', .74),
                ('Qua', .69),
                ('Qui', .81),
                ('Sex', .77),
                ('Sáb', .58),
                ('Dom', .36),
              ])
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          '${(item.$2 * 100).round()}%',
                          style: const TextStyle(color: _muted, fontSize: 10),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          height: 138 * item.$2,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: [_orange, Color(0xFFFF9A52)],
                            ),
                            borderRadius: BorderRadius.circular(7),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          item.$1,
                          style: const TextStyle(color: _muted, fontSize: 10),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          'Aderência semanal da rede · dados de exemplo',
          style: TextStyle(color: _muted, fontSize: 11),
        ),
      ],
    ),
  );

  Widget _classesOccupancyCard() => _card(
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _cardHeader(
          'Ocupação de aulas',
          'Reservas confirmadas para os próximos 7 dias',
        ),
        const SizedBox(height: 17),
        for (final item in const [
          ('Hyrox', 92),
          ('Spinning', 84),
          ('Muay thai', 72),
          ('Yoga', 58),
          ('Dança', 46),
        ]) ...[
          Row(
            children: [
              Expanded(child: Text(item.$1)),
              Text(
                '${item.$2}%',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: item.$2 / 100,
              minHeight: 8,
              backgroundColor: const Color(0xFF2B2C32),
              color: item.$2 >= 90 ? _orange : const Color(0xFFFF9A52),
            ),
          ),
          const SizedBox(height: 13),
        ],
      ],
    ),
  );

  Widget _peakHoursCard() => _card(
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _cardHeader('Horários de pico', 'Média de entradas por faixa horária'),
        const SizedBox(height: 24),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            for (final item in const [
              ('6h', .52),
              ('8h', .4),
              ('12h', .3),
              ('16h', .56),
              ('18h', .96),
              ('20h', .78),
            ])
              Expanded(
                child: Column(
                  children: [
                    Text(
                      '${(item.$2 * 100).round()}%',
                      style: const TextStyle(color: _muted, fontSize: 10),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      height: 110 * item.$2,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        color: item.$2 > .85
                            ? _orange
                            : const Color(0xFF55565E),
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      item.$1,
                      style: const TextStyle(color: _muted, fontSize: 10),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ],
    ),
  );

  Widget _attentionCard() => _card(
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _cardHeader('Pontos para acompanhar', 'Alertas operacionais da semana'),
        const SizedBox(height: 12),
        _notice(
          Icons.event_busy_outlined,
          '4 turmas lotadas',
          'Avalie abrir horários extras para Hyrox e Spinning.',
          _orange,
        ),
        const Divider(height: 22, color: Color(0xFF2C2D33)),
        _notice(
          Icons.trending_down,
          '12 alunos sem treino há 7 dias',
          'A equipe pode fazer contato e ajustar o plano.',
          const Color(0xFFFFC15A),
        ),
        const Divider(height: 22, color: Color(0xFF2C2D33)),
        _notice(
          Icons.check_circle_outline,
          'Aderência subiu 8%',
          'Comparação com a semana anterior.',
          const Color(0xFF72D7A2),
        ),
      ],
    ),
  );

  Widget _retentionPreview() => _card(
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _cardHeader(
          'Sinais de atenção à permanência',
          'Presença, aderência e reservas fictícias',
        ),
        const SizedBox(height: 13),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            _riskPill('Camila Santos', 'Alto · 82% demo'),
            _riskPill('Lucas Ferreira', 'Atenção · 61% demo'),
            _riskPill('Bruna Oliveira', 'Moderado · 38% demo'),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          'Exemplo ilustrativo; não é previsão validada de cancelamento.',
          style: TextStyle(color: _muted, fontSize: 11),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            onPressed: () => setState(() => _section = 5),
            icon: const Icon(Icons.arrow_forward),
            label: const Text('Ver retenção'),
          ),
        ),
      ],
    ),
  );

  Widget _riskPill(String name, String value) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
    decoration: BoxDecoration(
      color: const Color(0xFF222329),
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: const Color(0xFF36373E)),
    ),
    child: Text('$name · $value', style: const TextStyle(fontSize: 12)),
  );

  Widget _teamHighlights() => Wrap(
    spacing: 14,
    runSpacing: 14,
    children: [
      for (final item in const [
        ('Paula Nunes', 'Personal trainer', '24 alunos', '82% adesão'),
        ('Diego Rocha', 'Professor', '31 alunos', '79% adesão'),
        ('Aline Prado', 'Professora', '18 alunos', '88% adesão'),
      ])
        SizedBox(
          width: 310,
          child: _card(
            Row(
              children: [
                const CircleAvatar(
                  backgroundColor: Color(0xFF382017),
                  child: Icon(Icons.person_outline, color: _orange),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.$1,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${item.$2} · ${item.$3}',
                        style: const TextStyle(color: _muted, fontSize: 11),
                      ),
                      Text(
                        item.$4,
                        style: const TextStyle(color: _orange, fontSize: 11),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
    ],
  );

  Widget _studentsPage() {
    final chosen = _selectedStudent;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(
          'Alunos da organização',
          'Acompanhe adesão e atividade de treino',
        ),
        const SizedBox(height: 15),
        if (chosen != null) ...[
          _studentDetail(chosen),
          const SizedBox(height: 14),
        ],
        _card(
          Column(
            children: [
              for (var i = 0; i < _students.length; i++) ...[
                if (i > 0) const Divider(height: 1, color: Color(0xFF303138)),
                ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 5,
                    horizontal: 4,
                  ),
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xFF382017),
                    child: Text(
                      _students[i].$1
                          .split(' ')
                          .map((e) => e[0])
                          .take(2)
                          .join(),
                      style: const TextStyle(
                        color: _orange,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  title: Text(
                    _students[i].$1,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(
                    '${_students[i].$2} · último treino: ${_students[i].$4}',
                    style: const TextStyle(color: _muted, fontSize: 12),
                  ),
                  trailing: SizedBox(
                    width: 170,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          _students[i].$3,
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(width: 10),
                        _status(_students[i].$5),
                      ],
                    ),
                  ),
                  onTap: () =>
                      setState(() => _selectedStudent = _students[i].$1),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 14),
        _card(
          const Text(
            'Dados fictícios criados apenas para demonstrar o painel. A área real consulta somente alunos vinculados e respeita permissões do backend.',
            style: TextStyle(color: _muted),
          ),
        ),
      ],
    );
  }

  Widget _studentDetail(String name) => _card(
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: _cardHeader(name, 'Perfil demonstrativo · Unidade Centro'),
            ),
            IconButton(
              onPressed: () => setState(() => _selectedStudent = null),
              icon: const Icon(Icons.close),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _miniStat('Aderência', _studentDemoAdherence(name)),
            _miniStat('Treinos no mês', name == 'Camila Santos' ? '7' : '14'),
            _miniStat(
              'Último registro',
              name == 'Camila Santos' ? 'Há 5 dias' : 'Hoje · 06:18',
            ),
            _miniStat('Sinal de evasão', _studentDemoRisk(name)),
          ],
        ),
        const Divider(height: 24, color: Color(0xFF303138)),
        Row(
          children: [
            Expanded(
              child: Text(
                'Treino atual · Superior A',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
            OutlinedButton.icon(
              onPressed: () => _toast('Editor demonstrativo do Alpha Builder'),
              icon: const Icon(Icons.edit_outlined),
              label: const Text('Editar treino'),
            ),
          ],
        ),
        const SizedBox(height: 7),
        const Text(
          'Supino inclinado · 4×8–10\nRemada baixa pegada neutra · 4×10\nDesenvolvimento com halteres · 3×10\nRosca alternada · 3×12',
          style: TextStyle(color: _muted, height: 1.6),
        ),
        const SizedBox(height: 13),
        Wrap(
          spacing: 8,
          children: [
            FilledButton.icon(
              onPressed: () =>
                  _toast('Fluxo demonstrativo: prescrição pelo Builder'),
              icon: const Icon(Icons.playlist_add),
              label: const Text('Prescrever treino'),
            ),
            OutlinedButton.icon(
              onPressed: () =>
                  _toast('Fluxo demonstrativo: histórico de treino'),
              icon: const Icon(Icons.history),
              label: const Text('Ver histórico'),
            ),
            OutlinedButton.icon(
              onPressed: () => _toast('Fluxo demonstrativo: Alpha Progress'),
              icon: const Icon(Icons.insights),
              label: const Text('Ver evolução'),
            ),
          ],
        ),
      ],
    ),
  );

  Widget _teamPage() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _sectionTitle(
        'Professores e equipe',
        'Distribuição de alunos e aderência acompanhada',
      ),
      const SizedBox(height: 15),
      Wrap(
        spacing: 14,
        runSpacing: 14,
        children: [
          for (final item in const [
            ('Paula Nunes', 'Personal trainer', '24', '82%', 'Unidade Centro'),
            ('Diego Rocha', 'Professor', '31', '79%', 'Unidade Centro'),
            ('Aline Prado', 'Professora', '18', '88%', 'Unidade Jardim'),
            (
              'Marcos Lima',
              'Professor de Hyrox',
              '22',
              '91%',
              'Unidade Jardim',
            ),
          ])
            SizedBox(
              width: 390,
              child: _card(
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          backgroundColor: Color(0xFF382017),
                          child: Icon(Icons.person, color: _orange),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.$1,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              Text(
                                '${item.$2} · ${item.$5}',
                                style: const TextStyle(
                                  color: _muted,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.more_horiz, color: _muted),
                      ],
                    ),
                    const Divider(height: 23, color: Color(0xFF303138)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('${item.$3} alunos atribuídos'),
                        Text(
                          '${item.$4} aderência',
                          style: const TextStyle(
                            color: _orange,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: () =>
                          _toast('Distribuição demonstrativa de alunos'),
                      icon: const Icon(Icons.group_add_outlined),
                      label: const Text('Gerenciar alunos'),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    ],
  );

  Widget _classesPage() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Expanded(
            child: _sectionTitle(
              'Aulas e reservas',
              'Acompanhe ocupação e capacidade por unidade',
            ),
          ),
          FilledButton.icon(
            onPressed: () => _toast('Configuração demonstrativa de nova aula'),
            icon: const Icon(Icons.add),
            label: const Text('Nova aula'),
          ),
        ],
      ),
      const SizedBox(height: 15),
      _card(
        Column(
          children: [
            for (var i = 0; i < _classes.length; i++) ...[
              if (i > 0) const Divider(height: 1, color: Color(0xFF303138)),
              ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 6,
                  horizontal: 4,
                ),
                leading: Container(
                  width: 58,
                  height: 48,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xFF382017),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    _classes[i].$1,
                    style: const TextStyle(
                      color: _orange,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                title: Text(
                  _classes[i].$2,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(
                  '${_classes[i].$3} · ${_classes[i].$6}',
                  style: const TextStyle(color: _muted),
                ),
                trailing: SizedBox(
                  width: 150,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '${_classes[i].$4}/${_classes[i].$5} vagas',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 4),
                      LinearProgressIndicator(
                        value: _classes[i].$4 / _classes[i].$5,
                        color: _classes[i].$4 == _classes[i].$5
                            ? _orange
                            : const Color(0xFFFF9A52),
                        backgroundColor: const Color(0xFF2C2D33),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    ],
  );

  Widget _workoutsPage() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _sectionTitle(
        'Treinos da academia',
        'O professor prescreve pelo Alpha Builder existente',
      ),
      const SizedBox(height: 15),
      _card(
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _cardHeader(
              'Fluxo do profissional',
              'Prescrição individual e por grupos',
            ),
            const SizedBox(height: 14),
            _step(
              1,
              'Escolher aluno ou grupo',
              'O acesso respeita atribuição do professor e vínculo ativo.',
            ),
            _step(
              2,
              'Montar ou editar no Alpha Builder',
              'Biblioteca, exercícios, validações e regras existentes são reutilizados.',
            ),
            _step(
              3,
              'Prescrever e acompanhar',
              'A nova versão não altera treinos já executados; o Alpha Progress acompanha a evolução.',
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                FilledButton.icon(
                  onPressed: () =>
                      _toast('Demo: abrir Alpha Builder e criar prescrição'),
                  icon: const Icon(Icons.fitness_center),
                  label: const Text('Montar treino'),
                ),
                OutlinedButton.icon(
                  onPressed: () => setState(() {
                    _section = 1;
                    _selectedStudent = _students.first.$1;
                  }),
                  icon: const Icon(Icons.groups_outlined),
                  label: const Text('Escolher aluno'),
                ),
              ],
            ),
          ],
        ),
      ),
      const SizedBox(height: 14),
      Wrap(
        spacing: 14,
        runSpacing: 14,
        children: [
          for (final item in const [
            ('Força · Superior A', '8 exercícios · 3 alunos'),
            ('Força · Inferior B', '7 exercícios · 5 alunos'),
            ('Condicionamento Hyrox', '6 blocos · 2 grupos'),
          ])
            SizedBox(
              width: 350,
              child: _card(
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.view_list_outlined, color: _orange),
                    const SizedBox(height: 10),
                    Text(
                      item.$1,
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      item.$2,
                      style: const TextStyle(color: _muted, fontSize: 12),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: () =>
                          _toast('Modelo de demonstração: editar no Builder'),
                      icon: const Icon(Icons.edit_outlined),
                      label: const Text('Abrir modelo'),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    ],
  );

  Widget _pactoPage() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _sectionTitle(
        'Pacto e permanência',
        'Demonstração local; nenhuma chamada é enviada à API da Pacto',
      ),
      const SizedBox(height: 15),
      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFF382017),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: _orange.withValues(alpha: .5)),
        ),
        child: const Row(
          children: [
            Icon(Icons.science_outlined, color: _orange),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                'MODO SIMULADO · dados fictícios · sem credenciais ou acesso real à Pacto.',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 15),
      _card(
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _cardHeader(
              'Conector Pacto (simulado)',
              'BioTech Academia · duas unidades de demonstração',
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _miniStat(
                  'Conexão',
                  _pactoChecked ? 'Simulada OK' : 'Não testada',
                ),
                _miniStat(
                  'Última sincronização',
                  _syncCount == 0
                      ? 'Sem sincronização'
                      : 'Agora · demo $_syncCount',
                ),
                _miniStat('Unidades', '2 IDs fictícios'),
                _miniStat('Permissões', 'Presença e reservas'),
              ],
            ),
            const SizedBox(height: 15),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton.icon(
                  onPressed: () => setState(() => _pactoChecked = true),
                  icon: const Icon(Icons.link),
                  label: const Text('Testar conexão simulada'),
                ),
                OutlinedButton.icon(
                  onPressed: () => setState(() {
                    _pactoChecked = true;
                    _syncCount++;
                  }),
                  icon: const Icon(Icons.sync),
                  label: const Text('Sincronizar amostra'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              'O resultado é gerado localmente. Uma conexão real exige credenciais autorizadas e configuração protegida no backend.',
              style: TextStyle(color: _muted, fontSize: 12, height: 1.45),
            ),
          ],
        ),
      ),
      const SizedBox(height: 15),
      _card(
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _cardHeader(
              'Sinal ilustrativo de risco de evasão',
              'Apoio à priorização de contato; não é previsão validada',
            ),
            const SizedBox(height: 7),
            const Text(
              'Exemplo combina frequência recente, aderência e reservas perdidas fictícias. Percentuais apenas demonstram a interface e não têm calibração com cancelamentos reais.',
              style: TextStyle(color: _muted, fontSize: 12, height: 1.45),
            ),
            const SizedBox(height: 12),
            for (final row in const [
              (
                'Camila Santos',
                'Unidade Centro',
                'Há 5 dias',
                82,
                '2 reservas perdidas',
              ),
              (
                'Lucas Ferreira',
                'Unidade Jardim',
                'Há 4 dias',
                61,
                '1 reserva perdida',
              ),
              (
                'Bruna Oliveira',
                'Unidade Jardim',
                'Ontem',
                38,
                '0 reservas perdidas',
              ),
              (
                'Rafael Mendes',
                'Unidade Centro',
                'Hoje',
                12,
                '0 reservas perdidas',
              ),
            ])
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            row.$1,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          Text(
                            '${row.$2} · último treino ${row.$3} · ${row.$5}',
                            style: const TextStyle(color: _muted, fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 150,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '${row.$4}% · demo',
                            style: TextStyle(
                              color: row.$4 >= 65
                                  ? const Color(0xFFFF7A64)
                                  : row.$4 >= 35
                                  ? const Color(0xFFFFC15A)
                                  : const Color(0xFF72D7A2),
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 5),
                          LinearProgressIndicator(
                            value: row.$4 / 100,
                            color: row.$4 >= 65
                                ? const Color(0xFFFF7A64)
                                : const Color(0xFFFFC15A),
                            backgroundColor: const Color(0xFF303138),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
      const SizedBox(height: 14),
      _card(
        const Row(
          children: [
            Icon(Icons.privacy_tip_outlined, color: _orange),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                'A demonstração não mostra dieta, saúde ou conversas privadas com IA. O painel real depende de vínculo e autorização do backend.',
                style: TextStyle(color: _muted, fontSize: 12, height: 1.4),
              ),
            ),
          ],
        ),
      ),
    ],
  );

  String _studentDemoAdherence(String name) => switch (name) {
    'Camila Santos' => '43%',
    'Lucas Ferreira' => '65%',
    'Bruna Oliveira' => '71%',
    _ => '84%',
  };

  String _studentDemoRisk(String name) => switch (name) {
    'Camila Santos' => 'Alto · 82% demo',
    'Lucas Ferreira' => 'Atenção · 61% demo',
    'Bruna Oliveira' => 'Moderado · 38% demo',
    _ => 'Baixo · 12% demo',
  };

  Widget _responsivePair(Widget a, Widget b, double width) {
    if (width < 850) {
      return Column(children: [a, const SizedBox(height: 14), b]);
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: a),
        const SizedBox(width: 14),
        Expanded(child: b),
      ],
    );
  }

  Widget _card(Widget child) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: _surface,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: const Color(0xFF2D2E34)),
    ),
    child: child,
  );
  Widget _cardHeader(String title, String subtitle) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
      ),
      const SizedBox(height: 4),
      Text(subtitle, style: const TextStyle(color: _muted, fontSize: 12)),
    ],
  );
  Widget _sectionTitle(String title, String subtitle) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
      ),
      const SizedBox(height: 5),
      Text(subtitle, style: const TextStyle(color: _muted)),
    ],
  );
  Widget _miniStat(String title, String value) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    decoration: BoxDecoration(
      color: const Color(0xFF212228),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(color: _muted, fontSize: 10)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w800)),
      ],
    ),
  );
  Widget _status(String value) {
    final color = value == 'Em dia'
        ? const Color(0xFF72D7A2)
        : value == 'Atenção'
        ? const Color(0xFFFFC15A)
        : const Color(0xFFFF7373);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .13),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        value,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _notice(IconData icon, String title, String body, Color color) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Icon(icon, color: color, size: 20),
      const SizedBox(width: 10),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 3),
            Text(
              body,
              style: const TextStyle(color: _muted, fontSize: 12, height: 1.4),
            ),
          ],
        ),
      ),
    ],
  );
  Widget _step(int number, String title, String body) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 28,
          height: 28,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: Color(0xFF382017),
            shape: BoxShape.circle,
          ),
          child: Text(
            '$number',
            style: const TextStyle(color: _orange, fontWeight: FontWeight.w800),
          ),
        ),
        const SizedBox(width: 11),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 3),
              Text(
                body,
                style: const TextStyle(
                  color: _muted,
                  fontSize: 12,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
  void _toast(String message) => ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text(message)));
}

import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vibration/vibration.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const BugMaster3000());
}

class BugMaster3000 extends StatelessWidget {
  const BugMaster3000({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BugMaster 3000',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

// Tela Principal com Menu
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final Random _random = Random();
  int _pontos = 0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat();
    _loadPontos();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _loadPontos() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _pontos = prefs.getInt('pontos') ?? 0;
    });
  }

  void _vibrar() async {
    if (await Vibration.hasVibrator() ?? false) {
      Vibration.vibrate(duration: 50);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text(
          '🐛 BugMaster 3000',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Chip(
              label: Text(
                '⭐ $_pontos',
                style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
              ),
              backgroundColor: Colors.orange,
            ),
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 20),

              // Logo animado
              AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Transform.rotate(
                    angle: _controller.value * 2 * pi,
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        color: Colors.deepPurple,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.deepPurple.withOpacity(0.5),
                            blurRadius: 20,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.bug_report,
                        size: 60,
                        color: Colors.white,
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 30),

              const Text(
                'Bem-vindo ao BugMaster 3000!',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 10),

              const Text(
                '"O Pior App do Mundo"\n(mas é divertido, confia 😄)',
                style: TextStyle(fontSize: 16, color: Colors.grey),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 40),

              // Menu de opções
              _buildMenuCard(
                context,
                title: '🎮 Jogo do Clique Maluco',
                subtitle: 'Clique nos botões que fogem de você!',
                color: Colors.blue,
                onTap: () {
                  _vibrar();
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ClickGamePage()),
                  ).then((_) => _loadPontos());
                },
              ),

              const SizedBox(height: 15),

              _buildMenuCard(
                context,
                title: '🎰 Roleta da Sorte (ou Azar)',
                subtitle: 'Gire e descubra sua (des)sorte!',
                color: Colors.purple,
                onTap: () {
                  _vibrar();
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const RouletePage()),
                  ).then((_) => _loadPontos());
                },
              ),

              const SizedBox(height: 15),

              _buildMenuCard(
                context,
                title: '🎯 Quiz do Absurdo',
                subtitle: 'Perguntas que não fazem sentido!',
                color: Colors.orange,
                onTap: () {
                  _vibrar();
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const QuizPage()),
                  ).then((_) => _loadPontos());
                },
              ),

              const SizedBox(height: 15),

              _buildMenuCard(
                context,
                title: '🎪 Gerador de Desculpas',
                subtitle: 'A desculpa perfeita para qualquer situação!',
                color: Colors.green,
                onTap: () {
                  _vibrar();
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ExcusePage()),
                  ).then((_) => _loadPontos());
                },
              ),

              const SizedBox(height: 15),

              _buildMenuCard(
                context,
                title: '🧠 Teste de QI Invertido',
                subtitle: 'Quanto mais burro, mais pontos! 😂',
                color: Colors.red,
                onTap: () {
                  _vibrar();
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const IQTestPage()),
                  ).then((_) => _loadPontos());
                },
              ),

              const SizedBox(height: 15),

              _buildMenuCard(
                context,
                title: '🎲 O Botão Proibido',
                subtitle: 'NÃO CLIQUE! Sério, não clique...',
                color: Colors.deepOrange,
                onTap: () {
                  _vibrar();
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ForbiddenButtonPage()),
                  ).then((_) => _loadPontos());
                },
              ),

              const SizedBox(height: 15),

              _buildMenuCard(
                context,
                title: '🔩 Parafuso Solto?',
                subtitle: 'Descubra se você tem um parafuso solto!',
                color: Colors.indigo,
                onTap: () {
                  _vibrar();
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ParafusoSoltoPage()),
                  ).then((_) => _loadPontos());
                },
              ),

              const SizedBox(height: 30),

              // Footer
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Column(
                  children: [
                    Text(
                      '🏆 BugMaster 3000 🏆',
                      style: TextStyle(color: Colors.yellow, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Garantimos 100% de diversão\ne 0% de produtividade!',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: LinearGradient(
              colors: [color.withOpacity(0.7), color],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                color: Colors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// TELA 1: Jogo do Clique Maluco
class ClickGamePage extends StatefulWidget {
  const ClickGamePage({super.key});

  @override
  State<ClickGamePage> createState() => _ClickGamePageState();
}

class _ClickGamePageState extends State<ClickGamePage> {
  final Random _random = Random();
  int _pontos = 0;
  int _clicks = 0;
  double _buttonX = 0.5;
  double _buttonY = 0.5;
  int _tempo = 30;
  bool _jogoAtivo = false;
  Timer? _timer;
  Color _buttonColor = Colors.blue;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _iniciarJogo() {
    setState(() {
      _jogoAtivo = true;
      _tempo = 30;
      _pontos = 0;
      _clicks = 0;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_tempo > 0) {
        setState(() {
          _tempo--;
        });
      } else {
        _finalizarJogo();
      }
    });
  }

  void _finalizarJogo() async {
    _timer?.cancel();
    setState(() {
      _jogoAtivo = false;
    });

    final prefs = await SharedPreferences.getInstance();
    int pontosAtuais = prefs.getInt('pontos') ?? 0;
    await prefs.setInt('pontos', pontosAtuais + _pontos);

    if (mounted) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('🎮 Fim de Jogo!'),
          content: Text(
            'Você fez $_clicks cliques e ganhou $_pontos pontos!\n\n'
            '${_pontos > 15 ? "🏆 Incrível!" : _pontos > 10 ? "👍 Bom trabalho!" : "😅 Tente novamente!"}',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _iniciarJogo();
              },
              child: const Text('Jogar Novamente'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  void _clicarBotao() {
    if (!_jogoAtivo) return;

    setState(() {
      _clicks++;
      _pontos++;
      _buttonX = _random.nextDouble() * 0.8;
      _buttonY = _random.nextDouble() * 0.6;
      _buttonColor = Color.fromRGBO(
        _random.nextInt(256),
        _random.nextInt(256),
        _random.nextInt(256),
        1,
      );
    });

    Vibration.vibrate(duration: 30);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: const Text('🎮 Jogo do Clique Maluco'),
      ),
      body: Stack(
        children: [
          // Informações do jogo
          Positioned(
            top: 20,
            left: 20,
            right: 20,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildInfoCard('⏱️ Tempo', '$_tempo s', Colors.orange),
                    _buildInfoCard('🎯 Cliques', '$_clicks', Colors.green),
                    _buildInfoCard('⭐ Pontos', '$_pontos', Colors.purple),
                  ],
                ),
                if (!_jogoAtivo) ...[
                  const SizedBox(height: 40),
                  const Text(
                    'Clique no botão que aparece!\nEle vai fugir de você! 😈',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _iniciarJogo,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                    ),
                    child: const Text('INICIAR JOGO', style: TextStyle(fontSize: 20)),
                  ),
                ],
              ],
            ),
          ),

          // Botão que se move
          if (_jogoAtivo)
            Positioned(
              left: MediaQuery.of(context).size.width * _buttonX,
              top: 150 + (MediaQuery.of(context).size.height - 300) * _buttonY,
              child: GestureDetector(
                onTap: _clicarBotao,
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: _buttonColor,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: _buttonColor.withOpacity(0.5),
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Text(
                      '👆',
                      style: TextStyle(fontSize: 40),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
          Text(
            value,
            style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

// TELA 2: Roleta da Sorte
class RouletePage extends StatefulWidget {
  const RouletePage({super.key});

  @override
  State<RouletePage> createState() => _RolettePageState();
}

class _RolettePageState extends State<RouletePage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final Random _random = Random();
  bool _girando = false;
  String _resultado = 'Gire a roleta!';
  int _pontosGanhos = 0;

  final List<Map<String, dynamic>> _premios = [
    {'texto': '🎉 +100 pontos!', 'pontos': 100, 'cor': Colors.green},
    {'texto': '😭 -50 pontos', 'pontos': -50, 'cor': Colors.red},
    {'texto': '⭐ +50 pontos', 'pontos': 50, 'cor': Colors.blue},
    {'texto': '💀 Zerou tudo!', 'pontos': -999999, 'cor': Colors.black},
    {'texto': '🔥 +200 pontos!', 'pontos': 200, 'cor': Colors.orange},
    {'texto': '🎯 +25 pontos', 'pontos': 25, 'cor': Colors.purple},
    {'texto': '😎 +75 pontos', 'pontos': 75, 'cor': Colors.teal},
    {'texto': '🎪 -25 pontos', 'pontos': -25, 'cor': Colors.pink},
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _girarRoleta() async {
    if (_girando) return;

    setState(() {
      _girando = true;
      _resultado = 'Girando...';
    });

    _controller.forward(from: 0);
    Vibration.vibrate(duration: 1000);

    await Future.delayed(const Duration(seconds: 3));

    final premio = _premios[_random.nextInt(_premios.length)];

    setState(() {
      _girando = false;
      _resultado = premio['texto'];
      _pontosGanhos = premio['pontos'];
    });

    // Salvar pontos
    final prefs = await SharedPreferences.getInstance();
    int pontosAtuais = prefs.getInt('pontos') ?? 0;

    if (_pontosGanhos == -999999) {
      await prefs.setInt('pontos', 0);
    } else {
      await prefs.setInt('pontos', pontosAtuais + _pontosGanhos);
    }

    Vibration.vibrate(duration: 200);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        title: const Text('🎰 Roleta da Sorte'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Teste sua sorte!',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 40),

              // Roleta animada
              AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Transform.rotate(
                    angle: _controller.value * 10 * pi,
                    child: Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: SweepGradient(
                          colors: _premios.map((p) => p['cor'] as Color).toList(),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.purple.withOpacity(0.5),
                            blurRadius: 20,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Text(
                          '🎰',
                          style: TextStyle(fontSize: 60),
                        ),
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 40),

              // Resultado
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: _pontosGanhos > 0 ? Colors.green.withOpacity(0.2) :
                          _pontosGanhos < 0 ? Colors.red.withOpacity(0.2) :
                          Colors.grey.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: _pontosGanhos > 0 ? Colors.green :
                            _pontosGanhos < 0 ? Colors.red : Colors.grey,
                    width: 2,
                  ),
                ),
                child: Text(
                  _resultado,
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 40),

              // Botão girar
              ElevatedButton(
                onPressed: _girando ? null : _girarRoleta,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 20),
                  textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                child: Text(_girando ? 'GIRANDO...' : 'GIRAR ROLETA'),
              ),

              const SizedBox(height: 30),

              const Text(
                '⚠️ Cuidado com a caveira! ⚠️',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// TELA 3: Quiz do Absurdo
class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int _perguntaAtual = 0;
  int _pontos = 0;
  bool _respondido = false;
  int? _respostaSelecionada;

  final List<Map<String, dynamic>> _perguntas = [
    {
      'pergunta': 'Qual é a melhor forma de debugar um código?',
      'opcoes': [
        'Usar breakpoints',
        'Gritar com o computador',
        'Adicionar 100 print()',
        'Rezar e tentar novamente'
      ],
      'correta': 1,
      'explicacao': 'Obviamente gritar funciona! (não)'
    },
    {
      'pergunta': 'Quantos bugs existem no BugMaster 3000?',
      'opcoes': [
        'Nenhum',
        'Alguns',
        'Todos eles são features!',
        'Sim'
      ],
      'correta': 2,
      'explicacao': 'Não são bugs, são features exclusivas!'
    },
    {
      'pergunta': 'Qual a melhor linguagem de programação?',
      'opcoes': [
        'Python',
        'JavaScript',
        'HTML (claramente)',
        'Emojis 🎉'
      ],
      'correta': 3,
      'explicacao': 'Emojis são universais! 😄'
    },
    {
      'pergunta': 'Como resolver um erro 404?',
      'opcoes': [
        'Verificar a URL',
        'Ligar para o suporte',
        'Adicionar 400 até dar 404',
        'Fingir que não viu'
      ],
      'correta': 2,
      'explicacao': 'Matemática básica! 400 + 4 = 404'
    },
    {
      'pergunta': 'Qual o melhor horário para programar?',
      'opcoes': [
        'De manhã',
        'À tarde',
        '3h da madrugada com café',
        'Nunca'
      ],
      'correta': 2,
      'explicacao': 'Café + madrugada = código mágico!'
    },
  ];

  void _responder(int index) {
    if (_respondido) return;

    setState(() {
      _respondido = true;
      _respostaSelecionada = index;

      if (index == _perguntas[_perguntaAtual]['correta']) {
        _pontos += 20;
        Vibration.vibrate(duration: 100);
      } else {
        Vibration.vibrate(duration: 300);
      }
    });
  }

  void _proximaPergunta() {
    if (_perguntaAtual < _perguntas.length - 1) {
      setState(() {
        _perguntaAtual++;
        _respondido = false;
        _respostaSelecionada = null;
      });
    } else {
      _finalizarQuiz();
    }
  }

  void _finalizarQuiz() async {
    final prefs = await SharedPreferences.getInstance();
    int pontosAtuais = prefs.getInt('pontos') ?? 0;
    await prefs.setInt('pontos', pontosAtuais + _pontos);

    if (mounted) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('🎯 Quiz Finalizado!'),
          content: Text(
            'Você fez $_pontos pontos!\n\n'
            '${_pontos >= 80 ? "🏆 Mestre do Absurdo!" : _pontos >= 50 ? "👍 Muito bom!" : "😅 Pode melhorar!"}',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  _perguntaAtual = 0;
                  _pontos = 0;
                  _respondido = false;
                  _respostaSelecionada = null;
                });
              },
              child: const Text('Jogar Novamente'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text('Voltar'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final pergunta = _perguntas[_perguntaAtual];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        title: const Text('🎯 Quiz do Absurdo'),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Chip(
              label: Text(
                '⭐ $_pontos',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              backgroundColor: Colors.green,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Progresso
            LinearProgressIndicator(
              value: (_perguntaAtual + 1) / _perguntas.length,
              backgroundColor: Colors.grey[300],
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.orange),
            ),

            const SizedBox(height: 10),

            Text(
              'Pergunta ${_perguntaAtual + 1} de ${_perguntas.length}',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

            // Pergunta
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.orange, width: 2),
              ),
              child: Text(
                pergunta['pergunta'],
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 30),

            // Opções
            ...List.generate(
              (pergunta['opcoes'] as List).length,
              (index) => Padding(
                padding: const EdgeInsets.only(bottom: 15),
                child: ElevatedButton(
                  onPressed: () => _responder(index),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _respondido
                        ? (index == pergunta['correta']
                            ? Colors.green
                            : (index == _respostaSelecionada
                                ? Colors.red
                                : Colors.grey))
                        : Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(20),
                  ),
                  child: Text(
                    pergunta['opcoes'][index],
                    style: const TextStyle(fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),

            if (_respondido) ...[
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  pergunta['explicacao'],
                  style: const TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _proximaPergunta,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(15),
                ),
                child: Text(
                  _perguntaAtual < _perguntas.length - 1 ? 'PRÓXIMA PERGUNTA' : 'FINALIZAR',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ],),
        ),
      );
  }
}

// TELA 4: Gerador de Desculpas
class ExcusePage extends StatefulWidget {
  const ExcusePage({super.key});

  @override
  State<ExcusePage> createState() => _ExcusePageState();
}

class _ExcusePageState extends State<ExcusePage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final Random _random = Random();
  String _desculpa = 'Clique para gerar uma desculpa!';
  int _desculpasGeradas = 0;

  final List<String> _sujeitos = [
    'O cachorro',
    'Minha avó',
    'O Wi-Fi',
    'Meu despertador',
    'O GitHub',
    'O ChatGPT',
    'Meu gato',
    'O Stack Overflow',
    'O compilador',
    'A internet',
  ];

  final List<String> _acoes = [
    'comeu',
    'apagou',
    'escondeu',
    'hackeou',
    'destruiu',
    'roubou',
    'perdeu',
    'confundiu',
    'formatou',
    'bugou',
  ];

  final List<String> _objetos = [
    'meu código',
    'minha senha',
    'o arquivo',
    'meu projeto',
    'o trabalho',
    'a apresentação',
    'os dados',
    'o commit',
    'meu cérebro',
    'a motivação',
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _gerarDesculpa() async {
    _controller.forward(from: 0);
    Vibration.vibrate(duration: 50);

    setState(() {
      _desculpa = '${_sujeitos[_random.nextInt(_sujeitos.length)]} '
          '${_acoes[_random.nextInt(_acoes.length)]} '
          '${_objetos[_random.nextInt(_objetos.length)]}!';
      _desculpasGeradas++;
    });

    if (_desculpasGeradas % 5 == 0) {
      final prefs = await SharedPreferences.getInstance();
      int pontosAtuais = prefs.getInt('pontos') ?? 0;
      await prefs.setInt('pontos', pontosAtuais + 10);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('🎉 +10 pontos por criatividade!'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  }

  void _copiarDesculpa() {
    Clipboard.setData(ClipboardData(text: _desculpa));
    Vibration.vibrate(duration: 50);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('📋 Desculpa copiada!'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        title: const Text('🎪 Gerador de Desculpas'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Precisa de uma desculpa?',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              const Text(
                'Geramos a desculpa perfeita para você!',
                style: TextStyle(fontSize: 16, color: Colors.grey),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 40),

              // Desculpa gerada
              AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Transform.scale(
                    scale: 1.0 + (_controller.value * 0.1),
                    child: Container(
                      padding: const EdgeInsets.all(30),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.green, width: 3),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.green.withOpacity(0.3),
                            blurRadius: 10,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          const Text(
                            '💬',
                            style: TextStyle(fontSize: 40),
                          ),
                          const SizedBox(height: 15),
                          Text(
                            _desculpa,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 40),

              // Botões
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: _gerarDesculpa,
                    icon: const Icon(Icons.refresh),
                    label: const Text('GERAR'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),

                  const SizedBox(width: 15),

                  if (_desculpasGeradas > 0)
                    ElevatedButton.icon(
                      onPressed: _copiarDesculpa,
                      icon: const Icon(Icons.copy),
                      label: const Text('COPIAR'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                        textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                ],
              ),

              const SizedBox(height: 30),

              // Contador
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    const Text(
                      '📊 Estatísticas',
                      style: TextStyle(color: Colors.yellow, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Desculpas geradas: $_desculpasGeradas',
                      style: const TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                    Text(
                      'Gere 5 desculpas para ganhar pontos!',
                      style: TextStyle(color: Colors.green[300], fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// TELA 5: Teste de QI Invertido
class IQTestPage extends StatefulWidget {
  const IQTestPage({super.key});

  @override
  State<IQTestPage> createState() => _IQTestPageState();
}

class _IQTestPageState extends State<IQTestPage> {
  int _perguntaAtual = 0;
  int _pontos = 0;
  bool _respondido = false;
  int? _respostaSelecionada;

  final List<Map<String, dynamic>> _perguntas = [
    {
      'pergunta': 'Quanto é 2 + 2?',
      'opcoes': ['4', '22', 'Peixe', 'Janela'],
      'errada': 0, // A resposta CERTA é a errada aqui!
      'explicacao': 'Óbvio que é 4... mas aqui você ganha errando! 😂'
    },
    {
      'pergunta': 'Qual animal faz "au au"?',
      'opcoes': ['Cachorro', 'Gato', 'Elefante voador', 'Unicórnio'],
      'errada': 0,
      'explicacao': 'Todo mundo sabe que é cachorro... mas burrice rende mais pontos!'
    },
    {
      'pergunta': 'Qual a cor do céu?',
      'opcoes': ['Azul', 'Roxo com bolinhas', 'Transparente quadriculado', 'Amarelo fluorescente'],
      'errada': 0,
      'explicacao': 'Azul? Sério? Onde está sua criatividade burra?'
    },
    {
      'pergunta': 'Quantas patas tem um gato?',
      'opcoes': ['4', '7 e meia', '42', 'Depende do dia da semana'],
      'errada': 0,
      'explicacao': 'Gatos têm 4 patas... mas responder isso é muito inteligente!'
    },
    {
      'pergunta': 'Onde mora o Papai Noel?',
      'opcoes': ['Polo Norte', 'Na minha casa', 'Num iglu de pizza', 'No Acre'],
      'errada': 0,
      'explicacao': 'Polo Norte é muito óbvio. Prefira respostas criativas e absurdas!'
    },
  ];

  void _responder(int index) {
    if (_respondido) return;

    setState(() {
      _respondido = true;
      _respostaSelecionada = index;

      // Invertido: ganha mais pontos se errar!
      if (index == _perguntas[_perguntaAtual]['errada']) {
        // Acertou (mas aqui isso é ruim!)
        _pontos += 5;
        Vibration.vibrate(duration: 300);
      } else {
        // Errou (isso é BOM!)
        _pontos += 30;
        Vibration.vibrate(duration: 100);
      }
    });
  }

  void _proximaPergunta() {
    if (_perguntaAtual < _perguntas.length - 1) {
      setState(() {
        _perguntaAtual++;
        _respondido = false;
        _respostaSelecionada = null;
      });
    } else {
      _finalizarTeste();
    }
  }

  void _finalizarTeste() async {
    final prefs = await SharedPreferences.getInstance();
    int pontosAtuais = prefs.getInt('pontos') ?? 0;
    await prefs.setInt('pontos', pontosAtuais + _pontos);

    String titulo = '';
    if (_pontos >= 140) {
      titulo = '🏆 GÊNIO DA BURRICE!';
    } else if (_pontos >= 100) {
      titulo = '😎 Burrice Avançada!';
    } else if (_pontos >= 50) {
      titulo = '🤔 Burrice Mediana';
    } else {
      titulo = '😢 Inteligente demais...';
    }

    if (mounted) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(titulo),
          content: Text(
            'Você fez $_pontos pontos de burrice!\n\n'
            'Lembre-se: quanto mais burro, melhor! 🧠',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  _perguntaAtual = 0;
                  _pontos = 0;
                  _respondido = false;
                  _respostaSelecionada = null;
                });
              },
              child: const Text('Tentar Ser Mais Burro'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text('Voltar'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final pergunta = _perguntas[_perguntaAtual];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        title: const Text('🧠 Teste de QI Invertido'),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Chip(
              label: Text(
                '⭐ $_pontos',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              backgroundColor: Colors.green,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Aviso importante
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.2),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.red, width: 2),
              ),
              child: const Text(
                '⚠️ ATENÇÃO: Aqui você ganha MAIS pontos\nquanto MAIS ERRADO estiver! ⚠️',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 20),

            // Progresso
            LinearProgressIndicator(
              value: (_perguntaAtual + 1) / _perguntas.length,
              backgroundColor: Colors.grey[300],
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.red),
            ),

            const SizedBox(height: 10),

            Text(
              'Pergunta ${_perguntaAtual + 1} de ${_perguntas.length}',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

            // Pergunta
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.red, width: 2),
              ),
              child: Text(
                pergunta['pergunta'],
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 30),

            // Opções
            ...List.generate(
              (pergunta['opcoes'] as List).length,
              (index) => Padding(
                padding: const EdgeInsets.only(bottom: 15),
                child: ElevatedButton(
                  onPressed: () => _responder(index),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _respondido
                        ? (index == pergunta['errada']
                            ? Colors.orange // Resposta "certa" (mas vale menos)
                            : (index == _respostaSelecionada
                                ? Colors.green // Resposta "errada" (vale mais!)
                                : Colors.grey))
                        : Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(20),
                  ),
                  child: Text(
                    pergunta['opcoes'][index],
                    style: const TextStyle(fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),

            if (_respondido) ...[
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: _respostaSelecionada == pergunta['errada']
                      ? Colors.orange.withOpacity(0.2)
                      : Colors.green.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    Text(
                      _respostaSelecionada == pergunta['errada']
                          ? '😢 Você acertou... só +5 pontos'
                          : '🎉 ERROU! Parabéns! +30 pontos!',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      pergunta['explicacao'],
                      style: const TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _proximaPergunta,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(15),
                ),
                child: Text(
                  _perguntaAtual < _perguntas.length - 1 ? 'PRÓXIMA PERGUNTA' : 'VER RESULTADO',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// TELA 6: O Botão Proibido
class ForbiddenButtonPage extends StatefulWidget {
  const ForbiddenButtonPage({super.key});

  @override
  State<ForbiddenButtonPage> createState() => _ForbiddenButtonPageState();
}

class _ForbiddenButtonPageState extends State<ForbiddenButtonPage> with TickerProviderStateMixin {
  final Random _random = Random();
  int _cliques = 0;
  double _buttonX = 0.5;
  double _buttonY = 0.5;
  double _buttonSize = 150;
  String _mensagem = 'NÃO clique no botão vermelho!';
  Color _buttonColor = Colors.red;
  bool _buttonFugindo = false;
  Timer? _moveTimer;
  late AnimationController _shakeController;

  final List<String> _mensagensRaiva = [
    'Ei! Eu disse NÃO clique!',
    'Você não sabe ler?',
    'Sério? De novo?',
    'Para com isso!',
    'Você é teimoso, hein?',
    'Tá de brincadeira comigo?',
    'CHEGA!!! 😡',
    'Que parte de NÃO você não entendeu?',
    'Você é pior que criança!',
    'Eu vou fugir de você!',
    'Desisto... faz o que quiser 😤',
    'Ok, você ganhou... mas não fico feliz!',
  ];

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _moveTimer?.cancel();
    _shakeController.dispose();
    super.dispose();
  }

  void _clicarBotaoProibido() async {
    Vibration.vibrate(duration: 100);
    _shakeController.forward(from: 0);

    setState(() {
      _cliques++;

      if (_cliques >= 3 && !_buttonFugindo) {
        _buttonFugindo = true;
        _mensagem = 'Agora você me deixou bravo! Vou fugir!';
        _iniciarFuga();
      } else if (_cliques < 3) {
        _mensagem = _mensagensRaiva[_cliques - 1];
      }

      // O botão fica menor a cada clique
      if (_buttonSize > 50) {
        _buttonSize -= 15;
      }

      // Muda de cor aleatoriamente
      _buttonColor = Color.fromRGBO(
        _random.nextInt(256),
        _random.nextInt(256),
        _random.nextInt(256),
        1,
      );
    });

    // Ganhar pontos pela desobediência!
    if (_cliques % 5 == 0) {
      final prefs = await SharedPreferences.getInstance();
      int pontosAtuais = prefs.getInt('pontos') ?? 0;
      await prefs.setInt('pontos', pontosAtuais + 25);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('🎉 +25 pontos por desobediência! ($_cliques cliques)'),
            duration: const Duration(seconds: 2),
            backgroundColor: Colors.green,
          ),
        );
      }
    }

    // Easter egg aos 50 cliques
    if (_cliques == 50) {
      _mostrarConquista();
    }
  }

  void _iniciarFuga() {
    _moveTimer = Timer.periodic(const Duration(milliseconds: 800), (timer) {
      if (mounted && _buttonFugindo) {
        setState(() {
          _buttonX = _random.nextDouble() * 0.7;
          _buttonY = _random.nextDouble() * 0.6;
          _mensagem = _mensagensRaiva[3 + _random.nextInt(_mensagensRaiva.length - 3)];
        });
      }
    });
  }

  void _mostrarConquista() async {
    final prefs = await SharedPreferences.getInstance();
    int pontosAtuais = prefs.getInt('pontos') ?? 0;
    await prefs.setInt('pontos', pontosAtuais + 100);

    if (mounted) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: Colors.yellow[100],
          title: const Text(
            '🏆 CONQUISTA DESBLOQUEADA!',
            style: TextStyle(fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.emoji_events, size: 80, color: Colors.orange),
              SizedBox(height: 20),
              Text(
                '"MESTRE DA DESOBEDIÊNCIA"',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 10),
              Text(
                'Você clicou 50 vezes no botão proibido!\n\n+100 pontos de bônus! 🎉',
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('INCRÍVEL!'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        title: const Text('🎲 O Botão Proibido'),
      ),
      body: Stack(
        children: [
          // Instruções e contador
          Positioned(
            top: 20,
            left: 20,
            right: 20,
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.orange.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.orange, width: 3),
                  ),
                  child: Column(
                    children: [
                      Text(
                        _mensagem,
                        style: TextStyle(
                          fontSize: _cliques > 10 ? 20 : 18,
                          fontWeight: FontWeight.bold,
                          color: _cliques > 10 ? Colors.red : Colors.black,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 15),
                      Text(
                        'Cliques proibidos: $_cliques',
                        style: const TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                      if (_cliques >= 5)
                        Text(
                          '(+${(_cliques ~/ 5) * 25} pontos ganhos!)',
                          style: const TextStyle(fontSize: 14, color: Colors.green, fontWeight: FontWeight.bold),
                        ),
                    ],
                  ),
                ),
                if (_cliques == 0) ...[
                  const SizedBox(height: 20),
                  const Icon(Icons.arrow_downward, size: 40, color: Colors.red),
                  const SizedBox(height: 10),
                  const Text(
                    'Veja aquele botão vermelho?\nNÃO clique nele!',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ],
            ),
          ),

          // O Botão Proibido
          AnimatedPositioned(
            duration: Duration(milliseconds: _buttonFugindo ? 300 : 0),
            left: MediaQuery.of(context).size.width * _buttonX,
            top: 200 + (MediaQuery.of(context).size.height - 400) * _buttonY,
            child: AnimatedBuilder(
              animation: _shakeController,
              builder: (context, child) {
                final shake = sin(_shakeController.value * pi * 4) * 10;
                return Transform.translate(
                  offset: Offset(shake, 0),
                  child: GestureDetector(
                    onTap: _clicarBotaoProibido,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: _buttonSize,
                      height: _buttonSize,
                      decoration: BoxDecoration(
                        color: _buttonColor,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: _buttonColor.withOpacity(0.5),
                            blurRadius: 20,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              _cliques > 20 ? Icons.mood_bad : Icons.not_interested,
                              size: _buttonSize * 0.4,
                              color: Colors.white,
                            ),
                            const SizedBox(height: 5),
                            Text(
                              _buttonFugindo ? '😡' : '🚫',
                              style: TextStyle(fontSize: _buttonSize * 0.25),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ));
              },
            ),
          ),

          // Dica
          Positioned(
            bottom: 30,
            left: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.black87,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Column(
                children: [
                  Text(
                    '💡 Dica',
                    style: TextStyle(color: Colors.yellow, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'A cada 5 cliques você ganha pontos!\nQuantos você consegue?',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// TELA 7: Parafuso Solto?
class ParafusoSoltoPage extends StatefulWidget {
  const ParafusoSoltoPage({super.key});

  @override
  State<ParafusoSoltoPage> createState() => _ParafusoSoltoPageState();
}

class _ParafusoSoltoPageState extends State<ParafusoSoltoPage> {
  final List<String> _perguntas = [
    'Qual é a sua cor favorita?',
    'Quantos anos você tem?',
    'Qual é o seu hobby?',
    'Você prefere cachorro ou gato?',
    'Qual é a sua comida favorita?',
  ];

  final List<List<String>> _opcoes = [
    ['Vermelho', 'Azul', 'Verde', 'Amarelo'],
    ['10', '20', '30', '40'],
    ['Ler', 'Escrever', 'Viajar', 'Cozinhar'],
    ['Cachorro', 'Gato', 'Pássaro', 'Peixe'],
    ['Pizza', 'Sushi', 'Hambúrguer', 'Salada'],
  ];

  int _perguntaAtual = 0;
  List<int> _respostas = List.filled(7, -1);
  int _pontos = 0;

  void _responder(int index) {
    setState(() {
      _respostas[_perguntaAtual] = index;

      if (index == 0) {
        // Resposta "certa" (mas aqui é errada!)
        _pontos -= 10;
      } else {
        // Resposta "errada" (mas aqui é certa!)
        _pontos += 20;
      }

      if (_perguntaAtual < _perguntas.length - 1) {
        _perguntaAtual++;
      } else {
        _finalizarTeste();
      }
    });
  }

  void _finalizarTeste() async {
    final prefs = await SharedPreferences.getInstance();
    int pontosAtuais = prefs.getInt('pontos') ?? 0;
    await prefs.setInt('pontos', pontosAtuais + _pontos);

    String titulo = '';
    if (_pontos >= 100) {
      titulo = '🧠 GÊNIO!';
    } else if (_pontos >= 50) {
      titulo = '👍 Bom Trabalho!';
    } else {
      titulo = '😅 Continue Tentando!';
    }

    if (mounted) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(titulo),
          content: Text(
            'Você fez $_pontos pontos!\n\n'
            'Respostas: ${_respostas.sublist(0, _perguntaAtual + 1).map((e) => e == -1 ? '?' : e).join(' ')}',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  _perguntaAtual = 0;
                  _pontos = 0;
                  _respostas = List.filled(7, -1);
                });
              },
              child: const Text('Jogar Novamente'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text('Voltar'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
        title: const Text('🔩 Parafuso Solto?'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Teste se você tem um parafuso solto!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

            // Pergunta atual
            Text(
              _perguntas[_perguntaAtual],
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            // Opções de resposta
            ...List.generate(
              _opcoes[_perguntaAtual].length,
              (index) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: ElevatedButton(
                  onPressed: () => _responder(index),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(15),
                  ),
                  child: Text(
                    _opcoes[_perguntaAtual][index],
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ),

            const Spacer(),

            // Botão de pular
            ElevatedButton(
              onPressed: () {
                setState(() {
                  if (_perguntaAtual < _perguntas.length - 1) {
                    _perguntaAtual++;
                  } else {
                    _finalizarTeste();
                  }
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(15),
              ),
              child: const Text(
                'PULAR PERGUNTA',
                style: TextStyle(fontSize: 16),
              ),
            ),

            const SizedBox(height: 10),

            // Botão de finalizar
            ElevatedButton(
              onPressed: _finalizarTeste,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(15),
              ),
              child: const Text(
                'FINALIZAR TESTE',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


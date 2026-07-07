import 'package:fitvi_app/model/training_model.dart';
import 'package:flutter/material.dart';

const _primary = Color(0xFF1abc9c);
const _labels = ['A', 'B', 'C', 'D', 'E'];

class TrainingItemComponent extends StatelessWidget {
  final TrainingModel training;
  final Future<void> Function(TrainingModel) onStart;

  const TrainingItemComponent({
    super.key,
    required this.training,
    required this.onStart,
  });

  @override
  Widget build(BuildContext context) {
    final sessions = training.training_sessions ?? [];
    final nextSession = training.next_training_session;

    final nextIndex = sessions.indexWhere((s) => s.id == nextSession?.id);
    final currentLabel = nextIndex >= 0 ? _labels[nextIndex] : 'A';
    final exerciseCount = nextSession?.exercises?.length ?? 0;

    // Progresso hardcoded — substituir por dado real quando disponível
    const int completedDays = 10;
    const int totalDays = 130;
    const double progress = completedDays / totalDays;

    return GestureDetector(
      onTap: () => _showStartSheet(context, currentLabel, exerciseCount),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Linha 1 — label + sessão atual
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Ficha de treino",
                  style: TextStyle(
                    color: Colors.grey.shade400,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                // Badge sessão atual destacado
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _primary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.fitness_center_rounded,
                          size: 12, color: _primary),
                      const SizedBox(width: 4),
                      Text(
                        "Treino $currentLabel",
                        style: const TextStyle(
                          color: _primary,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            // Linha 2 — badges de sessão
            Row(
              children: [
                for (int i = 0; i < sessions.length; i++) ...[
                  _SessionBadge(
                    label: i < _labels.length ? _labels[i] : '?',
                    isActive: sessions[i].id == nextSession?.id,
                    isDone: nextIndex > 0 && i < nextIndex,
                  ),
                  if (i < sessions.length - 1) ...[
                    Expanded(
                      child: Container(
                        height: 1.5,
                        color: i < nextIndex
                            ? _primary.withValues(alpha: 0.4)
                            : Colors.grey.shade200,
                      ),
                    ),
                  ],
                ],
              ],
            ),

            const SizedBox(height: 14),

            // Linha 3 — exercícios e progresso de dias
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  exerciseCount > 0
                      ? "$exerciseCount exercício${exerciseCount > 1 ? 's' : ''}"
                      : "Sem exercícios",
                  style: TextStyle(
                    color: Colors.grey.shade500,
                    fontSize: 12,
                  ),
                ),
                Text(
                  "$completedDays/$totalDays dias",
                  style: const TextStyle(
                    color: _primary,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 6),

            // Barra de progresso
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 6,
                backgroundColor: Colors.grey.shade100,
                color: _primary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showStartSheet(
      BuildContext context, String sessionLabel, int exerciseCount) {
    final sessions = training.training_sessions ?? [];
    final hasHistoric = training.currently_historic_training_session != null;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => _StartSessionSheet(
        sessionLabel: sessionLabel,
        sessionCount: sessions.length,
        exerciseCount: exerciseCount,
        hasHistoric: hasHistoric,
        onConfirm: () => onStart(training),
      ),
    );
  }
}

class _StartSessionSheet extends StatelessWidget {
  final String sessionLabel;
  final int sessionCount;
  final int exerciseCount;
  final bool hasHistoric;
  final Future<void> Function() onConfirm;

  const _StartSessionSheet({
    required this.sessionLabel,
    required this.sessionCount,
    required this.exerciseCount,
    required this.hasHistoric,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 36),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 24),
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: hasHistoric
                  ? Colors.orange.withValues(alpha: 0.10)
                  : _primary.withValues(alpha: 0.10),
              shape: BoxShape.circle,
            ),
            child: Icon(
              hasHistoric
                  ? Icons.replay_rounded
                  : Icons.play_arrow_rounded,
              color: hasHistoric ? Colors.orange.shade600 : _primary,
              size: 34,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Treino ${sessionLabel}',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1A1A),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            hasHistoric
                ? 'Você tem uma sessão em andamento.'
                : 'Iniciar a sessão atual do seu treino?',
            style: TextStyle(fontSize: 14, color: Colors.grey.shade500),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            decoration: BoxDecoration(
              color: const Color(0xFFF4FAF8),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _InfoItem(
                  icon: Icons.layers_rounded,
                  value: '${sessionCount}',
                  label: 'Sessões',
                ),
                Container(width: 1, height: 32, color: Colors.grey.shade200),
                _InfoItem(
                  icon: Icons.fitness_center_rounded,
                  value: '${exerciseCount}',
                  label: 'Exercícios',
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed:
                      () => Navigator.of(context).pop(),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(50),
                    side: BorderSide(color: Colors.grey.shade300),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    'Cancelar',
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () async {
                    Navigator.of(context).pop();
                    await onConfirm();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        hasHistoric ? Colors.orange.shade500 : _primary,
                    disabledBackgroundColor:
                        (hasHistoric ? Colors.orange.shade500 : _primary)
                            .withValues(alpha: 0.6),
                    minimumSize: const Size.fromHeight(50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                          hasHistoric
                              ? 'Continuar de onde parei'
                              : 'Iniciar',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _InfoItem({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: _primary, size: 20),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: Color(0xFF1A1A1A),
          ),
        ),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
        ),
      ],
    );
  }
}

class _SessionBadge extends StatelessWidget {
  final String label;
  final bool isActive;
  final bool isDone;

  const _SessionBadge({
    required this.label,
    required this.isActive,
    required this.isDone,
  });

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;
    if (isActive) {
      bg = _primary;
      fg = Colors.white;
    } else if (isDone) {
      bg = _primary.withValues(alpha: 0.15);
      fg = _primary;
    } else {
      bg = Colors.grey.shade100;
      fg = Colors.grey.shade400;
    }

    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
        border: isActive ? Border.all(color: _primary, width: 2) : null,
      ),
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            color: fg,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}

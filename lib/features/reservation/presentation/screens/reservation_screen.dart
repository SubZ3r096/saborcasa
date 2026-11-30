import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:saborcasa/core/router/app_router.dart';
import 'package:saborcasa/features/reservation/presentation/bloc/reservation_state.dart';
import 'package:saborcasa/share/app_theme.dart';
import '../bloc/reservation_bloc.dart';
import '../bloc/reservation_event.dart';

class ReservationScreen extends StatefulWidget {
  const ReservationScreen({super.key});

  @override
  State<ReservationScreen> createState() => _ReservationScreenState();
}

class _ReservationScreenState extends State<ReservationScreen> {
  DateTime _selectedDate = DateTime.now();
  String _selectedTime = '9am';
  int _tableNumber = 1;
  int _guests = 1;
  int _timeIndex = 0;
  final int _totalTables = 15;

  final List<String> _times = List.generate(29, (i) {
    final totalMinutes = 9 * 60 + i * 30;
    final hour = totalMinutes ~/ 60;
    final minute = totalMinutes % 60;
    final period = hour < 12 ? 'am' : 'pm';
    final displayHour = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);
    final minuteStr = minute == 0 ? '' : ':30';
    return '$displayHour$minuteStr$period';
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // ── TopBar ───────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.restaurant_menu,
                        color: AppColors.primary,
                        size: 22,
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'SaborCasa',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () =>
                        Navigator.pushNamed(context, AppRouter.profile),
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.border),
                      ),
                      child: const Icon(
                        Icons.person_outline,
                        color: AppColors.primary,
                        size: 22,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.border),
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new,
                        color: AppColors.primary,
                        size: 18,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Text(
                    'Reservas',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    // ── Calendario ─────────────────────
                    _buildCalendar(),
                    const SizedBox(height: 20),

                    // ── Mesa ───────────────────────────
                    const Text(
                      'Número de mesa',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildTableSelector(),
                    const SizedBox(height: 20),

                    // ── Horas ──────────────────────────
                    const Text(
                      'Horas disponibles',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildTimeSelector(),
                    const SizedBox(height: 20),

                    // ── Personas ───────────────────────
                    const Text(
                      'Cantidad de personas',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildGuestSelector(),
                    const SizedBox(height: 28),

                    // ── Botones ────────────────────────
                    _buildButtons(),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCalendar() {
    return
    /*GestureDetector(
      behavior: HitTestBehavior.translucent,
      //onHorizontalDragEnd: (details) {
        if (details.primaryVelocity == null) return;
        setState(() {
          if (details.primaryVelocity! < 0) {
            _selectedDate = DateTime(
              _selectedDate.year,
              _selectedDate.month + 1,
              1,
            );
          } else {
            _selectedDate = DateTime(
              _selectedDate.year,
              _selectedDate.month - 1,
              1,
            );
          }
        });
      },
      child:*/
    Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () => setState(
                  () => _selectedDate = DateTime(
                    _selectedDate.year,
                    _selectedDate.month - 1,
                    1,
                  ),
                ),
                child: const Icon(
                  Icons.arrow_back_ios,
                  color: AppColors.primary,
                  size: 18,
                ),
              ),
              Text(
                _monthName(_selectedDate.month),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: AppColors.primary,
                ),
              ),
              GestureDetector(
                onTap: () => setState(
                  () => _selectedDate = DateTime(
                    _selectedDate.year,
                    _selectedDate.month + 1,
                    1,
                  ),
                ),
                child: const Icon(
                  Icons.arrow_forward_ios,
                  color: AppColors.primary,
                  size: 18,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: ['D', 'L', 'M', 'X', 'J', 'V', 'S']
                .map(
                  (d) => SizedBox(
                    width: 32,
                    child: Text(
                      d,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 8),
          _buildDaysGrid(),
        ],
      ),
    );
    // );
  }

  Widget _buildDaysGrid() {
    final firstWeekday = DateTime(
      _selectedDate.year,
      _selectedDate.month,
      1,
    ).weekday;
    final firstDay = firstWeekday == 7 ? 0 : firstWeekday;
    final daysInMonth = DateTime(
      _selectedDate.year,
      _selectedDate.month + 1,
      0,
    ).day;
    final cells = <Widget>[];

    for (int i = 0; i < firstDay; i++) {
      cells.add(const SizedBox(width: 32, height: 32));
    }

    for (int day = 1; day <= daysInMonth; day++) {
      final isSelected = _selectedDate.day == day;
      cells.add(
        InkWell(
          onTap: () {
            print('dia seleccionado: $day');
            setState(() {
              _selectedDate = DateTime(
                _selectedDate.year,
                _selectedDate.month,
                day,
              );
            });
            context.read<ReservationBloc>().add(
              CheckAvailability(
                DateTime(_selectedDate.year, _selectedDate.month, day),
                tableNumber: _tableNumber,
                time: _selectedTime,
              ),
            );
          },
          child: Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary : Colors.transparent,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                '$day',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected ? Colors.white : AppColors.textPrimary,
                ),
              ),
            ),
          ),
        ),
      );
    }

    final remaining = (7 - cells.length % 7) % 7;
    for (int i = 0; i < remaining; i++) {
      cells.add(const SizedBox(width: 32, height: 32));
    }

    final rows = <Widget>[];
    for (int i = 0; i < cells.length; i += 7) {
      rows.add(
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: cells.sublist(
            i,
            i + 7 > cells.length ? cells.length : i + 7,
          ),
        ),
      );
      rows.add(const SizedBox(height: 6));
    }
    return Column(children: rows);
  }

  Widget _buildTableSelector() {
    return BlocBuilder<ReservationBloc, ReservationState>(
      builder: (context, resState) {
        final isOccupied = resState.occupiedTables.contains(_tableNumber);
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onHorizontalDragEnd: (details) {
            if (details.primaryVelocity == null) return;
            setState(() {
              if (details.primaryVelocity! < 0) {
                if (_tableNumber < _totalTables) _tableNumber++;
              } else {
                if (_tableNumber > 1) _tableNumber--;
              }
            });
            context.read<ReservationBloc>().add(
              CheckAvailability(
                _selectedDate,
                tableNumber: _tableNumber,
                time: _selectedTime,
              ),
            );
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    if (_tableNumber > 1) _tableNumber--;
                  });
                  context.read<ReservationBloc>().add(
                    CheckAvailability(
                      _selectedDate,
                      tableNumber: _tableNumber,
                      time: _selectedTime,
                    ),
                  );
                },
                child: const Icon(
                  Icons.arrow_back_ios,
                  color: AppColors.primary,
                  size: 18,
                ),
              ),
              const SizedBox(width: 16),
              GestureDetector(
                onTap: () {
                  if (isOccupied) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Esta mesa ya tiene una reservacion en ese horario',
                        ),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (child, animation) => SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(1, 0),
                      end: Offset.zero,
                    ).animate(animation),
                    child: FadeTransition(opacity: animation, child: child),
                  ),
                  child: Container(
                    key: ValueKey(_tableNumber),
                    width: 100,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: isOccupied ? Colors.grey.shade200 : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isOccupied
                            ? Colors.grey
                            : AppColors.primary.withOpacity(0.4),
                      ),
                    ),
                    child: Text(
                      'Mesa $_tableNumber',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: isOccupied ? Colors.grey : AppColors.primary,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              GestureDetector(
                onTap: () {
                  setState(() {
                    if (_tableNumber < _totalTables) _tableNumber++;
                  });
                  context.read<ReservationBloc>().add(
                    CheckAvailability(
                      _selectedDate,
                      tableNumber: _tableNumber,
                      time: _selectedTime,
                    ),
                  );
                },
                child: const Icon(
                  Icons.arrow_forward_ios,
                  color: AppColors.primary,
                  size: 18,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTimeSelector() {
    return BlocBuilder<ReservationBloc, ReservationState>(
      builder: (context, resState) {
        final visibleTimes = _times.sublist(
          _timeIndex,
          (_timeIndex + 3).clamp(0, _times.length),
        );
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onHorizontalDragEnd: (details) {
            if (details.primaryVelocity == null) return;
            setState(() {
              if (details.primaryVelocity! < 0) {
                if (_timeIndex + 3 < _times.length) _timeIndex++;
              } else {
                if (_timeIndex > 0) _timeIndex--;
              }
            });
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () => setState(() {
                  if (_timeIndex > 0) _timeIndex--;
                }),
                child: const Icon(
                  Icons.arrow_back_ios,
                  color: AppColors.primary,
                  size: 18,
                ),
              ),
              const SizedBox(width: 8),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, animation) => SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(1, 0),
                    end: Offset.zero,
                  ).animate(animation),
                  child: FadeTransition(opacity: animation, child: child),
                ),
                child: Row(
                  key: ValueKey(_timeIndex),
                  mainAxisSize: MainAxisSize.min,
                  children: visibleTimes.map((t) {
                    final isSelected = _selectedTime == t;
                    final isOccupied = resState.occupiedTimes.contains(t);
                    return GestureDetector(
                      onTap: () {
                        if (isOccupied) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Este horario no esta disponible para esta mesa',
                              ),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                        setState(() {
                          _selectedTime = t;
                        });
                        context.read<ReservationBloc>().add(
                          CheckAvailability(
                            _selectedDate,
                            tableNumber: _tableNumber,
                            time: _selectedTime,
                          ),
                        );
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: isOccupied
                              ? Colors.grey.shade200
                              : isSelected
                              ? AppColors.primary
                              : Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.primary),
                        ),
                        child: Text(
                          t,
                          style: TextStyle(
                            color: isOccupied
                                ? Colors.grey
                                : isSelected
                                ? Colors.white
                                : AppColors.primary,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => setState(() {
                  if (_timeIndex + 3 < _times.length) _timeIndex++;
                }),
                child: const Icon(
                  Icons.arrow_forward_ios,
                  color: AppColors.primary,
                  size: 18,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildGuestSelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () => setState(() {
            if (_guests > 1) _guests--;
          }),
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.remove, color: Colors.white, size: 20),
          ),
        ),
        Container(
          width: 60,
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.border),
          ),
          child: Text(
            '$_guests',
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
        GestureDetector(
          onTap: () => setState(() => _guests++),
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.add, color: Colors.white, size: 20),
          ),
        ),
      ],
    );
  }

  Widget _buildButtons() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () => Navigator.pop(context),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.primary,
              side: const BorderSide(color: AppColors.primary),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: const Text(
              'Cancelar',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton(
            onPressed: () {
              final state = context.read<ReservationBloc>().state;
              if (state.occupiedTables.contains(_tableNumber)) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('La mesa ya esta reservada para ese horario'),
                    backgroundColor: Colors.red,
                  ),
                );
                return;
              }
              context.read<ReservationBloc>().add(
                SetReservationConfig(
                  date: _selectedDate,
                  time: _selectedTime,
                  tableNumber: _tableNumber,
                  guests: _guests,
                ),
              );
              Navigator.pushNamed(context, '/reservation-menu');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: const Text(
              'Continuar',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ],
    );
  }

  String _monthName(int month) {
    const months = [
      'Enero',
      'Febrero',
      'Marzo',
      'Abril',
      'Mayo',
      'Junio',
      'Julio',
      'Agosto',
      'Septiembre',
      'Octubre',
      'Noviembre',
      'Diciembre',
    ];
    return months[month - 1];
  }
}

import 'dart:io';

class CliChecklistItem {
  final String title;
  final String phase;
  bool completed;

  CliChecklistItem(this.title, this.phase, {this.completed = false});
}

void main() {
  final items = <CliChecklistItem>[
    CliChecklistItem('Pack 3-day emergency water & dry food supply', 'Before'),
    CliChecklistItem('Charge phones, power banks, and emergency radio', 'Before'),
    CliChecklistItem('Secure windows, doors, and loose outdoor items', 'Before'),
    CliChecklistItem('Keep ID documents & medicines in waterproof bag', 'Before'),
    CliChecklistItem('Know the route to nearest open cyclone shelter', 'Before'),
    CliChecklistItem('Stay indoors away from windows during high winds', 'During'),
    CliChecklistItem('Switch off main electricity & gas if flooding starts', 'During'),
    CliChecklistItem('Wait for official all-clear before going outside', 'After'),
  ];

  while (true) {
    final doneCount = items.where((i) => i.completed).length;
    stdout.writeln('\n=== Stormia: Cyclone Preparation Checklist ($doneCount/${items.length}) ===');
    for (var i = 0; i < items.length; i++) {
      final mark = items[i].completed ? 'x' : ' ';
      stdout.writeln('${i + 1}. [$mark] [${items[i].phase}] ${items[i].title}');
    }
    stdout.writeln('\nEnter item number to toggle, "r" to reset, or "q" to quit:');
    stdout.write('> ');
    final input = stdin.readLineSync()?.trim().toLowerCase();

    if (input == 'q') {
      stdout.writeln('Stay Safe, Stay Prepared!');
      break;
    } else if (input == 'r') {
      for (final item in items) {
        item.completed = false;
      }
      stdout.writeln('Checklist reset.');
    } else {
      final index = int.tryParse(input ?? '');
      if (index != null && index >= 1 && index <= items.length) {
        items[index - 1].completed = !items[index - 1].completed;
      } else {
        stdout.writeln('Invalid input. Please enter 1-${items.length}, "r", or "q".');
      }
    }
  }
}

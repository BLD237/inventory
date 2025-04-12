// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:flutter/material.dart';

class AppTables extends StatefulWidget {
  final List<DataRow> rows;
  final List<DataColumn> columns;
  final int rowsperpage;

  const AppTables({
    super.key,
    required this.rows,
    required this.columns,
    this.rowsperpage = 10,
  });

  @override
  State<AppTables> createState() => _AppTablesState();
}

class _AppTablesState extends State<AppTables> {
  int _currentpage = 0;
  int _totalpages = 0;
  @override
  void initState() {
    super.initState();
    _totalpages = (widget.rows.length / widget.rowsperpage).ceil();
  }

  @override
  Widget build(BuildContext context) {
    int start = _currentpage * widget.rowsperpage;
    int end = start + widget.rowsperpage;
    if (end > widget.rows.length) end = widget.rows.length;
    List<DataRow> currentPageRows = widget.rows.sublist(start, end);
    return Column(
      children: [
        Table(
          border: TableBorder(
           
            horizontalInside: BorderSide(width: 1.0, color: Colors.grey)
          ),
          children: [
            TableRow(
              children: widget.columns
                  .map((column) => TableCell(child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(column.label, style: TextStyle(fontWeight: FontWeight.bold),),
                  )))
                  .toList(),
            ),
            ...currentPageRows
                .map((row) => TableRow(
                    children: row.cells
                        .map((cell) => TableCell(child: Padding(
                          padding: const EdgeInsets.all(15),
                          child: Text(cell),
                        )))
                        .toList()))
                .toList()
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
                onPressed: _currentpage > 0
                    ? () {
                        setState(() {
                          _currentpage--;
                        });
                      }
                    : null,
                icon: Icon(Icons.arrow_back)),
            Text('Page ${_currentpage + 1} of ${(widget.rows.length / widget.rowsperpage).ceil()}'),
            IconButton(
                onPressed: _currentpage < (widget.rows.length / widget.rowsperpage).ceil()- 1
                    ? () {
                        setState(() {
                          _currentpage++;
                        });
                      }
                    : null,
                icon: Icon(Icons.arrow_forward))
          ],
        )
      ],
    );
  }
}

class Table1 extends StatelessWidget {
  const Table1({super.key});

  @override
  Widget build(BuildContext context) {
    List<DataColumn> columns = [
      DataColumn(label: "Name"),
      DataColumn(label: 'Sold Quantity'),
      DataColumn(label: 'Remain Quantity'),
      DataColumn(label: "Price")
    ];
    List<DataRow> rows = [
      DataRow(cells: ['Surf Excel', '30', '12', '100']),
      DataRow(cells: ['Rin', '30', '12', '200']),
      DataRow(cells: ['Parle G', '54', '12', '110']),
      DataRow(cells: ['Coca Cola', '21', '12', '310']),
      DataRow(cells: ['Tomato sauce', '30', '12', '11']),
      DataRow(cells: ['Tea', '10', '12', '102']),
      DataRow(cells: ['Milk', '20', '12', '230']),
      DataRow(cells: ['Beef', '30', '12', '101']),

    ];
    return AppTables(rows: rows, columns: columns, rowsperpage: 4,);
  }
}

class DataRow {
  final List<String> cells;
  DataRow({required this.cells});
}

class DataColumn {
  final String label;
  DataColumn({required this.label});
}

import 'package:flutter/material.dart';

class MissionCard extends StatefulWidget {
  final String title;
  final String description;
  final String reward;
  final Color backgroundColor;

  final bool showProgress;
  final int progress;
  final int total;
  final VoidCallback? onViewMission;

  const MissionCard({
    super.key,
    required this.title,
    required this.description,
    required this.reward,
    required this.backgroundColor,
    this.showProgress = false,
    this.progress = 0,
    this.total = 0,
    this.onViewMission,
  });

  @override
  State<MissionCard> createState() => _MissionCardState();
}

class _MissionCardState extends State<MissionCard> {
  bool _joined = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: widget.backgroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Reward badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF3E0),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              widget.reward,
              style: const TextStyle(
                color: Colors.orange,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 8),

          // Title
          Expanded(
            child: Align(
              alignment: Alignment.topLeft,
              child: Text(
                widget.title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),

          // Either show ProgressBar (HomePage)
          //or Join Button (RewardsScreen)
          if (widget.showProgress) ...[
            LinearProgressIndicator(
              value: widget.total > 0 ? widget.progress / widget.total : 0,
              backgroundColor: Colors.white54,
              color: Colors.deepPurple,
              minHeight: 6,
              borderRadius: BorderRadius.circular(4),
            ),
            const SizedBox(height: 6),
            Text(
              "${widget.progress} of ${widget.total}",
              style: const TextStyle(fontSize: 12, color: Colors.black54),
            ),
          ] else ...[
            SizedBox(
              width: double.infinity,
              height: 40,
              child: _joined
                  ? OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.deepPurple,
                        side: const BorderSide(color: Colors.deepPurple),
                        textStyle: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      onPressed: null,
                      child: const Text("Joined"),
                    )
                  : OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.deepPurple,
                        side: const BorderSide(color: Colors.deepPurple),
                        textStyle: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      onPressed: () {
                        if (widget.onViewMission != null) {
                          widget.onViewMission?.call();
                        }

                        // setState(() {
                        //   _joined = true;
                        // });
                      },
                      child: const Text("View Mission"),
                    ),
            ),
          ],
        ],
      ),
    );
  }
}

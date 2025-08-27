import '../../../core/routes/imports.dart';
import '../provider/access_log_provider.dart';

class CalendarWidget extends StatefulWidget {
  final AccessLogProvider provider;

  const CalendarWidget({
    super.key,
    required this.provider,
  });

  @override
  State<CalendarWidget> createState() => _CalendarWidgetState();
}

class _CalendarWidgetState extends State<CalendarWidget> {
  late ScrollController scrollController;

  @override
  void initState() {
    super.initState();
    scrollController = ScrollController();
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToSelectedDate();
    });
  }

  @override
  void didUpdateWidget(CalendarWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.provider.selectedDate.month != widget.provider.selectedDate.month ||
        oldWidget.provider.selectedDate.year != widget.provider.selectedDate.year) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _scrollToSelectedDate();
      });
    }
  }
  
  void _scrollToSelectedDate() {
    if (scrollController.hasClients) {
      final selectedDay = widget.provider.selectedDate.day;
      final itemWidth = 58.0; // 50 width + 8 margin (4 on each side)
      final screenWidth = MediaQuery.of(context).size.width;
      final containerPadding = 40.0; // Total horizontal padding of calendar container
      final availableWidth = screenWidth - containerPadding;
      
      // Calculate position of selected item's center
      final selectedItemCenter = (selectedDay - 1) * itemWidth + (itemWidth / 2);
      
      // Calculate offset to center this item in the available width
      final targetOffset = selectedItemCenter - (availableWidth / 2);
      
      // Clamp the offset to valid scroll range
      final maxScroll = scrollController.position.maxScrollExtent;
      final minScroll = scrollController.position.minScrollExtent;
      final clampedOffset = targetOffset.clamp(minScroll, maxScroll);
      
      scrollController.animateTo(
        clampedOffset,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: gapAll(16),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: widget.provider.previousMonth,
                child: Container(
                  width: w(40),
                  height: h(40),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      SvgIcons.assetsIconsBack,
                      width: w(24),
                      height: h(24),
                    ),
                  ),
                ),
              ),
              Text(
                _getMonthYear(widget.provider.selectedDate),
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: t(16),
                ),
              ),
              GestureDetector(
                onTap: widget.provider.nextMonth,
                child: Container(
                  width: w(40),
                  height: h(40),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                 child: Center(
                    child: SvgPicture.asset(
                      SvgIcons.assetsIconsForward,
                      width: w(24),
                      height: h(24),
                    ),
                  ),
                ),
              ),
            ],
          ),
          gapVertical(10),
          SizedBox(
            height: h(70),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              controller: scrollController,
              itemCount: _getDaysInMonth(widget.provider.selectedDate),
              itemBuilder: (context, index) {
                final day = index + 1;
                final date = DateTime(widget.provider.selectedDate.year, widget.provider.selectedDate.month, day);
                final dayName = _getDayName(date.weekday);
                final isSelected = widget.provider.selectedDate.day == day;
                
                return GestureDetector(
                  onTap: () => widget.provider.selectDate(DateTime(widget.provider.selectedDate.year, widget.provider.selectedDate.month, day)),
                  child: Container(
                    width: w(50),
                    margin: gapSymmetric(horizontal: 4),
                    child: _buildDateColumn(day.toString(), dayName, isSelected),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateColumn(String day, String dayName, bool isSelected) {
    return Column(
      children: [
        Container(
          width: w(50),
          height: h(70),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                day,
                style: TextStyle(
                  fontSize: t(18),
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              Text(
                dayName,
                style: TextStyle(
                  fontSize: t(12),
                  fontWeight: FontWeight.w400,
                  color: Colors.black,
                ),
              ),
              if (isSelected)
                Container(
                  width: w(6),
                  height: h(6),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    shape: BoxShape.circle,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  int _getDaysInMonth(DateTime date) {
    return DateTime(date.year, date.month + 1, 0).day;
  }

  String _getDayName(int weekday) {
    switch (weekday) {
      case 1: return 'Mo';
      case 2: return 'Tu';
      case 3: return 'We';
      case 4: return 'Th';
      case 5: return 'Fr';
      case 6: return 'Sa';
      case 7: return 'Su';
      default: return '';
    }
  }

  String _getMonthYear(DateTime date) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return '${months[date.month - 1]} ${date.year}';
  }
}
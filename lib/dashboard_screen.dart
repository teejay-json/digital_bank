import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final transactions = [
      {
        "title": "Withdrawal",
        "date": "Apr 21, 2024",
        "amount": "-₦70,000",
        "icon": "assets/Withdrawal.svg",
      },
      {
        "title": "Deposit",
        "date": "Apr 20, 2024",
        "amount": "+₦100,000",
        "icon": "assets/Deposit.svg",
      },
      {
        "title": "Transfer",
        "date": "Apr 19, 2024",
        "amount": "-₦20,000",
        "icon": "assets/Transfers.svg",
      },
      {
        "title": "Withdrawal",
        "date": "Apr 18, 2024",
        "amount": "-₦1,500",
        "icon": "assets/Withdrawal.svg",
      },
      {
        "title": "Withdrawal",
        "date": "Apr 17, 2024",
        "amount": "-₦5,000",
        "icon": "assets/Withdrawal.svg",
      },
      {
        "title": "Deposit",
        "date": "Apr 23, 2024",
        "amount": "+30,000",
        "icon": "assets/Deposit.svg",
      },
      {
        "title": "Deposit",
        "date": "Apr 26, 2024",
        "amount": "+26,000",
        "icon": "assets/Deposit.svg"
      }
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        currentIndex: 0,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.black54,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/Dashboard.svg',
              colorFilter: const ColorFilter.mode(Colors.black54, BlendMode.srcIn),
              height: 24,
            ),
            activeIcon: SvgPicture.asset(
              'assets/Dashboard.svg',
              colorFilter: const ColorFilter.mode(Colors.teal, BlendMode.srcIn),
              height: 24,
            ),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/transfer.svg',
              colorFilter: const ColorFilter.mode(Colors.black54, BlendMode.srcIn),
              height: 24,
            ),
            activeIcon: SvgPicture.asset(
              'assets/transfer.svg',
              colorFilter: const ColorFilter.mode(Colors.teal, BlendMode.srcIn),
              height: 24,
            ),
            label: 'Transfer',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/cards.svg',
              colorFilter: const ColorFilter.mode(Colors.black54, BlendMode.srcIn),
              height: 24,
            ),
            activeIcon: SvgPicture.asset(
              'assets/cards.svg',
              colorFilter: const ColorFilter.mode(Colors.teal, BlendMode.srcIn),
              height: 24,
            ),
            label: 'Cards',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/savings.svg',
              colorFilter: const ColorFilter.mode(Colors.black54, BlendMode.srcIn),
              height: 24,
            ),
            activeIcon: SvgPicture.asset(
              'assets/savings.svg',
              colorFilter: const ColorFilter.mode(Colors.teal, BlendMode.srcIn),
              height: 24,
            ),
            label: 'Savings',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/settings.svg',
              colorFilter: const ColorFilter.mode(Colors.black54, BlendMode.srcIn),
              height: 24,
            ),
            activeIcon: SvgPicture.asset(
              'assets/settings.svg',
              colorFilter: const ColorFilter.mode(Colors.teal, BlendMode.srcIn),
              height: 24,
            ),
            label: 'Settings',
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(top: 5, bottom: 5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Logo
              Padding(
                padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 8),
                child: SvgPicture.asset(
                  'assets/images/logo.svg',
                  height: 60,
                  fit: BoxFit.contain,
                ),
              ),

              // Available Balance
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF00BFA5), Color(0xFF00796B)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'AVAILABLE BALANCE',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                          letterSpacing: 1,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        '\$20,765.34',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Account Number',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        '4321345678',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Recent Transactions - Boxed
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.black12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Text(
                          'Recent Transactions',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 18,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      const Divider(
                        thickness: 1,
                        height: 1,
                        color: Colors.black12,
                      ),
                      ListView.separated(
                        padding: const EdgeInsets.all(16.0),
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: transactions.length,
                        separatorBuilder: (_, __) => const Divider(
                          thickness: 1,
                          height: 32,
                          color: Colors.black12,
                        ),
                        itemBuilder: (context, index) {
                          final tx = transactions[index];
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  // No background on icon
                                  SizedBox(
                                    height: 48,
                                    width: 48,
                                    child: SvgPicture.asset(
                                      tx["icon"] as String,
                                      height: 48,
                                      width: 48,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        tx["title"] as String,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w500,
                                          color: Colors.black,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        tx["date"] as String,
                                        style: const TextStyle(
                                          color: Colors.black45,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              Text(
                                tx["amount"] as String,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:mmg_driver/widget/app_text_style.dart';

class ExpenseViewWidget extends StatelessWidget {
  const ExpenseViewWidget({
    super.key,
    required this.tripSheetNo,
    required this.vehicleNo,
    required this.requestDate,
    required this.amount,
    required this.liter,
    required this.requestType,
    required this.status,
    required this.approvedLiter,
    required this.approvedAmt,
  });

  final String tripSheetNo;
  final String vehicleNo;
  final String requestDate;
  final String amount;
  final String liter;
  final String approvedLiter;
  final String approvedAmt;
  final String requestType;
  final String status;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 10.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Color(0xffE2E4E9), width: 1),
          color: Color(0xffFFFFFF),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text("TripSheetNo : ", style: AppTextStyle.common(color: Color(0xff667085))),
                  Text(tripSheetNo, style: AppTextStyle.common(fontWeight: FontWeight.bold)),
                ],
              ),
              SizedBox(height: 5),
              Row(
                children: [
                  Text("VehicleNo : ", style: AppTextStyle.common(color: Color(0xff667085))),
                  Text(vehicleNo, style: AppTextStyle.common(fontWeight: FontWeight.bold)),
                ],
              ),
              SizedBox(height: 5),
              Row(
                children: [
                  Text("RequestDate : ", style: AppTextStyle.common(color: Color(0xff667085))),
                  Text(requestDate, style: AppTextStyle.common(fontWeight: FontWeight.bold)),
                ],
              ),
              SizedBox(height: 5),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  requestType == "Adv"
                      ? Row(
                        children: [
                          Text("Amount : ", style: AppTextStyle.common(color: Color(0xff667085))),
                          Text(amount, style: AppTextStyle.common(fontWeight: FontWeight.bold)),
                        ],
                      )
                      : Row(
                        children: [
                          Text("Liter : ", style: AppTextStyle.common(color: Color(0xff667085))),
                          Text(liter, style: AppTextStyle.common(fontWeight: FontWeight.bold)),
                        ],
                      ),
                  requestType != "Adv"
                      ? Row(
                        children: [
                          Text(
                            "Approved Liter : ",
                            style: AppTextStyle.common(color: Color(0xff667085)),
                          ),
                          Text(
                            approvedLiter,
                            style: AppTextStyle.common(fontWeight: FontWeight.bold),
                          ),
                        ],
                      )
                      : SizedBox(),
                ],
              ),
              SizedBox(height: requestType == "Adv" ? 5 : 0),
              requestType == "Adv"
                  ? Row(
                    children: [
                      Text(
                        "Approved Amount : ",
                        style: AppTextStyle.common(color: Color(0xff667085)),
                      ),
                      Text(approvedAmt, style: AppTextStyle.common(fontWeight: FontWeight.bold)),
                    ],
                  )
                  : SizedBox(),
              const SizedBox(height: 10),
              Row(
                children: [
                  Icon(
                    status == "Approved"
                        ? Icons.check_circle
                        : status == "Rejected"
                        ? Icons.cancel
                        : Icons.warning,
                    color:
                        status == "Approved"
                            ? Colors.green
                            : status == "Rejected"
                            ? Colors.red
                            : Colors.amber,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    status,
                    style: AppTextStyle.common(
                      fontWeight: FontWeight.bold,
                      color:
                          status == "Approved"
                              ? Colors.green
                              : status == "Rejected"
                              ? Colors.red
                              : Colors.amber,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

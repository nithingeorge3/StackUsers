//
//  UserMapper.swift
//  StackUsers
//
//  Created by Nitin George on 25/10/2025.
//

import Foundation

protocol UserMapperType {
//    func map(_ resp: AccountResponse) -> (items: [AccountItem], totalPlanValue: Double)
}

struct UserListMapper: UserMapperType {

//    func map(_ response: AccountResponse) -> (items: [AccountItem], totalPlanValue: Double) {
//
//        let totalPlanValue = response.totalPlanValue ?? 0
//
//        // grouping products by their wrapperId elseignore
//        let productResponses = response.productResponses ?? []
//        let productsByWrapperId: [String: [ProductResponse]] = productResponses.reduce(into: [:]) { dict, product in
//            guard let wrapperId = product.wrapperID else { return }
//            dict[wrapperId, default: []].append(product)
//        }
//
//        func preferredProduct(forWrapperId wrapperId: String) -> ProductResponse? {
//            let candidates = productsByWrapperId[wrapperId] ?? []
//            return candidates.sorted { lhs, rhs in
//                //selected first
//                let lhsIsSelected = lhs.isSelected ?? false
//                let rhsIsSelected = rhs.isSelected ?? false
//                if lhsIsSelected != rhsIsSelected { return lhsIsSelected }
//
//                //non-cash first
//                let lhsIsCashBox = lhs.isCashBox ?? false
//                let rhsIsCashBox = rhs.isCashBox ?? false
//                if lhsIsCashBox != rhsIsCashBox { return !lhsIsCashBox }
//
//                //higher plan value first
//                let lhsPlanValue = lhs.planValue ?? 0
//                let rhsPlanValue = rhs.planValue ?? 0
//                if lhsPlanValue != rhsPlanValue { return lhsPlanValue > rhsPlanValue }
//
//                return (lhs.id ?? 0) > (rhs.id ?? 0)
//            }
//            .first
//        }
//
//        let items: [AccountItem] = (response.accounts ?? []).compactMap { account in
//            guard
//                let wrapperId = account.wrapper?.id,
//                let product = preferredProduct(forWrapperId: wrapperId),
//                let investorProductId = product.id
//            else { return nil }
//
//            return AccountItem(
//                id: investorProductId,
//                name: account.name ?? product.product?.friendlyName ?? "Account",
//                type: account.type ?? product.product?.type ?? "Account",
//                planValue: account.wrapper?.totalValue ?? product.planValue ?? 0,
//                moneybox: product.moneybox ?? 0,
//                quickAddDeposit: product.personalisation?.quickAddDeposit?.amount
//            )
//        }
//
//        return (items, totalPlanValue)
//    }
}

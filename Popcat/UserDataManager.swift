//
//  UserDataManager.swift
//  Popcat
//
//  Created by Daegeon Choi on 2021/03/08.
//

import Foundation

enum UserDataKey {
    static let popCount = "popCount"
    static let popCountVisibility = "popCountVisibility"
    static let isNotFirstLaunch = "isNotFirstLaunch"
}

class UserDataManager {
    // MARK: - Properties
    private let userDefaults = UserDefaults.standard

    // MARK: - Generic Get & Set UserDefault Data

    // Generic setter for any UserDefaults value
    func setUserData<T>(key: String, value: T) {
        userDefaults.set(value, forKey: key)
    }

    // Generic getter for any UserDefaults value
    func getUserData<T>(key: String) -> T? {
        return userDefaults.object(forKey: key) as? T
    }

    // MARK: - Get UserDefault Data

    // Get Pop Count
    func getPopCount() -> Int {
        return getUserData(key: UserDataKey.popCount) ?? 0
    }

    // Get Pop Visibility
    func getPopVisibility() -> Bool {
        return getUserData(key: UserDataKey.popCountVisibility) ?? true
    }

    // Get Is Not Initial Launch
    func getIsNotInitialLaunch() -> Bool {
        return getUserData(key: UserDataKey.isNotFirstLaunch) ?? false
    }

    // MARK: - Set UserDefault Data

    // Set Pop Count
    func setPopCount(popCount: Int) {
        setUserData(key: UserDataKey.popCount, value: popCount)
    }

    // Set Pop Visibility
    func setPopVisibility(popVisibility: Bool) {
        setUserData(key: UserDataKey.popCountVisibility, value: popVisibility)
    }

    // Set Is Not Initial Launch
    func setIsNotInitialLaunch(isNotFirst: Bool) {
        setUserData(key: UserDataKey.isNotFirstLaunch, value: isNotFirst)
    }

    // MARK: - Show All Data
    func showAllData() {
        print("Pop Count: \(getPopCount())")
        print("Pop Visibility: \(getPopVisibility())")
        print("Is Not Initial Launch: \(getIsNotInitialLaunch())")
    }

    // MARK: - Init UserDefault data at First launch
    func initDataAtFirstLaunch() {
        if userDefaults.object(forKey: UserDataKey.isNotFirstLaunch) == nil {
            setPopCount(popCount: 0)
            setPopVisibility(popVisibility: true)
            setIsNotInitialLaunch(isNotFirst: false)
        }
    }
}

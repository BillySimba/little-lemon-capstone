package com.littlelemon.littlelemon

import android.content.Context
import androidx.compose.runtime.Composable
import androidx.navigation.NavHostController
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable

@Composable
fun NavigationComposable(
    context: Context,
    navController: NavHostController,
    database: AppDatabase
) {
    val sharedPreferences = context.getSharedPreferences("LittleLemon", Context.MODE_PRIVATE)
    val isLoggedIn = sharedPreferences.getBoolean("isLoggedIn", false)
    val startDestination = if (isLoggedIn) Home.route else Onboarding.route

    NavHost(
        navController = navController,
        startDestination = startDestination
    ) {
        composable(Onboarding.route) {
            OnboardingScreen(context = context, navController = navController)
        }
        composable(Home.route) {
            HomeScreen(navController = navController, database = database)
        }
        composable(Profile.route) {
            ProfileScreen(context = context, navController = navController)
        }
    }
}

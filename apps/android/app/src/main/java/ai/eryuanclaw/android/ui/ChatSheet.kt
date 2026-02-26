package ai.eryuanclaw.android.ui

import androidx.compose.runtime.Composable
import ai.eryuanclaw.android.MainViewModel
import ai.eryuanclaw.android.ui.chat.ChatSheetContent

@Composable
fun ChatSheet(viewModel: MainViewModel) {
  ChatSheetContent(viewModel = viewModel)
}

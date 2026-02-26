package ai.eryuanclaw.android.protocol

import org.junit.Assert.assertEquals
import org.junit.Test

class EryuanClawProtocolConstantsTest {
  @Test
  fun canvasCommandsUseStableStrings() {
    assertEquals("canvas.present", EryuanClawCanvasCommand.Present.rawValue)
    assertEquals("canvas.hide", EryuanClawCanvasCommand.Hide.rawValue)
    assertEquals("canvas.navigate", EryuanClawCanvasCommand.Navigate.rawValue)
    assertEquals("canvas.eval", EryuanClawCanvasCommand.Eval.rawValue)
    assertEquals("canvas.snapshot", EryuanClawCanvasCommand.Snapshot.rawValue)
  }

  @Test
  fun a2uiCommandsUseStableStrings() {
    assertEquals("canvas.a2ui.push", EryuanClawCanvasA2UICommand.Push.rawValue)
    assertEquals("canvas.a2ui.pushJSONL", EryuanClawCanvasA2UICommand.PushJSONL.rawValue)
    assertEquals("canvas.a2ui.reset", EryuanClawCanvasA2UICommand.Reset.rawValue)
  }

  @Test
  fun capabilitiesUseStableStrings() {
    assertEquals("canvas", EryuanClawCapability.Canvas.rawValue)
    assertEquals("camera", EryuanClawCapability.Camera.rawValue)
    assertEquals("screen", EryuanClawCapability.Screen.rawValue)
    assertEquals("voiceWake", EryuanClawCapability.VoiceWake.rawValue)
  }

  @Test
  fun screenCommandsUseStableStrings() {
    assertEquals("screen.record", EryuanClawScreenCommand.Record.rawValue)
  }
}

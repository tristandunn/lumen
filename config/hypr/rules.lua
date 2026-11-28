hl.window_rule({
  name  = "calender-and-reader",
  match = { class = "^com\\.tristandunn\\.(calendar|reader)$" },

  float  = true,
  size   = "monitor_w*0.8 monitor_h*0.8",
  center = true,
})

hl.window_rule({
  name  = "weather",
  match = { class = "^com\\.tristandunn\\.weather$" },

  float  = true,
  size   = "568 860",
  center = true,
})

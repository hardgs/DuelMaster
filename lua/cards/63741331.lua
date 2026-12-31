-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63741331, "Fog Control", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Tribute 1 face-up \"Cloudian\" monster you control. Place 3 Fog Counters on 1 face-up monster.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "cloudian" }, kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "counter", mode = "add", kind = "Fog", n = 3, sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)

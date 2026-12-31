-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65261141, "Nightmare Pain", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can destroy 1 DARK monster in your hand or face-up field, and if you do, add 1 \"Yubel\", or 1 card that mentions it, from your Deck to your hand, except \"Nightmare Pain\". While you control a \"Yubel\" monster, your opponent's monsters that can attack must attack \"Yubel\" mons",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { attribute = "DARK", kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "yubel" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)

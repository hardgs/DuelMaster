-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61976639, "Secret Password", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add 1 \"Live\u{2606}Twin\" or \"Evil\u{2605}Twin\" Spell/Trap from your Deck to your hand. If you control a \"Ki-sikil\" monster and control a \"Lil-la\" monster, you can add 1 \"Evil\u{2605}Twin\" monster from your Deck to your hand instead.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "live\u{2606}twin", "evil\u{2605}twin" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "evil\u{2605}twin" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)

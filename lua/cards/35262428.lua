-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35262428, "Wiseman's Chalice", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control no monsters, select 1 monster in your opponent's Graveyard. Special Summon it.",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "During the End Phase of this turn, give control of that Special Summoned monster to your opponent. The monster cannot be Tributed, or used as a Synchro Material Monster, while it is face-up on the field.",
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, who = "opponent" })
    end,
  }
end)

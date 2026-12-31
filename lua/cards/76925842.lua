-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76925842, "Darknight Parshath", function(c)
  c:ignition{
    range = { "grave" },
    description = "If this card destroys an opponent's monster by battle: You can banish 1 DARK monster from your Graveyard; draw 1 card.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { attribute = "DARK", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card gains 100 ATK for each DARK monster in your Graveyard.",
    stat = { atk = function(g, t) return 100 * #kit.candidates({ t = "cards", who = "me", where = "grave", filter = { attribute = "DARK", kind = "monster" } }, g) end },
  }
end)

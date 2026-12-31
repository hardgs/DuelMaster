-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99315585, "The Phantom Knights of Cloven Helm", function(c)
  c:continuous{
    range = { "monster" },
    description = "If a \"Phantom Knights\" card(s) is sent to your GY: This card gains 500 ATK.",
    stat = { atk = 500 },
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY; during the End Phase of this turn, add 1 \"Phantom Knights\" card from your GY to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { names = { "phantom knights" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)

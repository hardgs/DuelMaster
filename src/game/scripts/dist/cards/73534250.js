// GENERATED from 73534250.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(73534250, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "normal_summoned",
    description: "When this card is Normal Summoned while your opponent controls a Special Summoned monster: You can target 1 \"Blackwing\" Tuner in your Graveyard; you cannot Special Summon monsters from the Extra Deck for the rest of this turn, except \"Blackwing\" monsters, also Special Summon that monster, but its ef",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? (len(kit_candidates({
        t: "cards",
        who: "opponent",
        where: "field",
        filter: {
          kind: "monster",
        },
      }, g)) > 0) : $0);
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["blackwing"],
          isTuner: true,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Blackwing - Tornado the Reverse Wind" });

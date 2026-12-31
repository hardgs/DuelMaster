// GENERATED from 98126725.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_self_ok } from '../kit.js';

export default defineCard(98126725, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "normal_summoned",
    mandatory: true,
    description: "If this card is Normal Summoned while you control a \"Six Samurai\" monster: Declare 1 Monster Type; while this card is face-up on the field, monsters with the declared Monster Type cannot declare an attack or be Special Summoned.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? (len(kit_candidates({
        t: "cards",
        who: "me",
        where: "field",
        filter: {
          names: ["six samurai"],
          kind: "monster",
        },
      }, g)) > 0) : $0);
    },
    operation: (g) => {
    },
  });
}, { name: "Shien's Advisor" });

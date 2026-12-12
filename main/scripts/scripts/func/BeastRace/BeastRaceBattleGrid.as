package func.BeastRace
{
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import net.protocol.soul.Send;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import wx.core.UIComponent;
   
   public class BeastRaceBattleGrid extends UIComponent
   {
      
      private var m_view:MovieClip;
      
      private var m_mcHoder:F_absGrid;
      
      private var m_mcBattle:MovieClip;
      
      private var m_mcBg:MovieClip;
      
      private var m_battleBtn:SimpleButton;
      
      private var m_index:int;
      
      public function BeastRaceBattleGrid(param1:MovieClip, param2:int)
      {
         super();
         m_view = param1;
         m_index = param2;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_mcHoder = new F_absGrid(1,m_view["fla_beastGrid"]);
         m_battleBtn = m_view["fla_btnBattle"] as SimpleButton;
         m_battleBtn.visible = false;
         m_mcBattle = m_view["fla_mcBattle"] as MovieClip;
         m_mcBattle.visible = false;
         m_mcBg = m_view["fla_mcBeastGrid"];
         m_mcBg.gotoAndStop(this.m_index);
         m_battleBtn.addEventListener("click",onBattleClick);
      }
      
      private function onBattleClick(param1:MouseEvent) : void
      {
         Send.sendBeastBattle(GameData.me.slotID,GameData.me.soulID,this.m_index);
      }
      
      private function checkOpen(param1:int) : Boolean
      {
         var _loc2_:Boolean = false;
         switch(this.m_index - 1)
         {
            case 0:
               _loc2_ = true;
               break;
            case 1:
               _loc2_ = param1 >= 3;
               break;
            case 2:
               _loc2_ = param1 >= 4;
         }
         return _loc2_;
      }
      
      private function clearData() : void
      {
         this.m_mcHoder.addOrUpdateIcon(null);
         this.m_battleBtn.visible = false;
         this.m_mcBattle.visible = false;
      }
      
      public function setData(param1:SoulSlotData) : void
      {
         var _loc2_:Array = null;
         var _loc4_:Boolean = false;
         var _loc3_:PropBaseData = null;
         if(this.checkOpen(param1.ball.quality))
         {
            this.m_view.filters = null;
            _loc2_ = param1.ball.getBeastInfo(this.m_index);
            if(_loc2_[0] != 0)
            {
               _loc4_ = this.m_index == param1.ball.beastSlot;
               this.m_battleBtn.visible = !_loc4_;
               this.m_mcBattle.visible = _loc4_;
               _loc3_ = GameData.g_propList.getProp(_loc2_[0]);
               if(_loc3_)
               {
                  _loc3_.beastLvl = _loc2_[3];
                  _loc3_.beastAbility = _loc2_[1];
                  _loc3_.quality = _loc2_[2];
               }
               this.m_mcHoder.addOrUpdateIcon(_loc3_);
            }
            else
            {
               this.clearData();
            }
         }
         else
         {
            this.clearData();
            this.m_view.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
   }
}


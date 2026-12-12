package ui.soul.godSelected
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import func.mallActivity.MallMainViewControl;
   import net.protocol.soul.Send;
   import uiComponent.F_displayPlugin;
   import uiComponent.grid.F_absGrid;
   
   public class WeaponGhostReward extends F_displayPlugin
   {
      
      private static var WEAPON_GHOST_REWARD:Array = [[12202,1]];
      
      private var m_kMainView:MovieClip;
      
      private var m_btnGetReward:SimpleButton;
      
      private var m_btnGoShop:SimpleButton;
      
      private var m_vecItem:Vector.<F_absGrid>;
      
      public function WeaponGhostReward(param1:MovieClip)
      {
         super(param1);
         m_kMainView = param1;
         InitUI();
         RegisterEvent();
      }
      
      private function InitUI() : void
      {
         m_btnGetReward = m_kMainView["fla_btnGetReward"];
         m_btnGoShop = m_kMainView["fla_btnGoShop"];
         m_vecItem = new Vector.<F_absGrid>();
         m_vecItem.push(new F_absGrid(0,m_kMainView["fla_mcItem1"]));
         m_vecItem.push(new F_absGrid(0,m_kMainView["fla_mcItem2"]));
         m_vecItem.push(new F_absGrid(0,m_kMainView["fla_mcItem3"]));
         m_vecItem.push(new F_absGrid(0,m_kMainView["fla_mcItem4"]));
         m_vecItem.push(new F_absGrid(0,m_kMainView["fla_mcItem5"]));
      }
      
      private function RegisterEvent() : void
      {
         m_btnGetReward.addEventListener("click",OnBtnGetRewardClicked);
         m_btnGoShop.addEventListener("click",OnBtnGoShopClicked);
         Global.g_LocalEvents.addEventListener("WEAPON_GHOST_REWARD_DATA",OnUpdate);
      }
      
      public function Update() : void
      {
         var _loc2_:PropBaseData = null;
         var _loc3_:Array = null;
         var _loc1_:int = 0;
         if(GameData.weaponGhostReward == -1)
         {
            Send.sendGetSpiritCompenstateData();
         }
         if(GameData.weaponGhostReward == 2)
         {
            m_btnGoShop.visible = false;
            m_btnGetReward.visible = true;
            _loc1_ = 0;
            while(_loc1_ < WEAPON_GHOST_REWARD.length)
            {
               if(_loc1_ >= m_vecItem.length)
               {
                  break;
               }
               _loc3_ = WEAPON_GHOST_REWARD[_loc1_];
               _loc2_ = GameData.g_propList.getProp(_loc3_[0]);
               _loc2_.curHeapNum = _loc3_[1];
               m_vecItem[_loc1_].addOrUpdateIcon(_loc2_);
               _loc1_++;
            }
         }
         else
         {
            m_btnGoShop.visible = true;
            m_btnGetReward.visible = false;
         }
      }
      
      private function OnUpdate(param1:Event) : void
      {
         Update();
      }
      
      private function OnBtnGetRewardClicked(param1:MouseEvent) : void
      {
         Send.sendGetSpiritCompenstateReward();
      }
      
      private function OnBtnGoShopClicked(param1:MouseEvent) : void
      {
         MallMainViewControl.getInstance().openToTab(2,4);
      }
   }
}


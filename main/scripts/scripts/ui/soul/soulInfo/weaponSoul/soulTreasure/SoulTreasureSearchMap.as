package ui.soul.soulInfo.weaponSoul.soulTreasure
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.handBook.chooseSoul.ChooseSoulPanel;
   import net.protocol.soul.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import ui.soul.soulInfo.weaponSoul.SoulTreasureControl;
   import uiComponent.F_displayPlugin;
   import uiComponent.grid.F_absGridSoulByUID;
   import uiComponent.text.F_label;
   
   public class SoulTreasureSearchMap extends F_displayPlugin
   {
      
      private static const SEARCH_GP_NEED:Array = [0,0,0,0,1,3,6];
      
      private var m_mcMainItem:MovieClip;
      
      private var m_mcName:MovieClip;
      
      private var m_mcIcon:MovieClip;
      
      private var m_txtStatus:F_label;
      
      private var m_mcSoul:MovieClip;
      
      private var m_mcHead:F_absGridSoulByUID;
      
      private var m_btnAdd:SimpleButton;
      
      private var m_btnDel:SimpleButton;
      
      private var m_iIndex:int;
      
      public function SoulTreasureSearchMap(param1:MovieClip, param2:int)
      {
         super(param1);
         m_mcMainItem = param1;
         m_iIndex = param2;
         initUI();
         RegisterEvent();
      }
      
      public function get mapID() : int
      {
         return m_iIndex;
      }
      
      private function initUI() : void
      {
         m_mcName = m_mcMainItem["fla_mcName"];
         m_mcIcon = m_mcMainItem["fla_mcIcon"];
         m_txtStatus = new F_label(m_mcMainItem["fla_textStatus"]);
         m_mcSoul = m_mcMainItem["fla_mcSoul"];
         m_mcHead = new F_absGridSoulByUID(m_mcSoul["fla_mcHead"]);
         m_btnAdd = m_mcSoul["fla_btnAdd"];
         m_btnDel = m_mcSoul["fla_btnDel"];
      }
      
      private function RegisterEvent() : void
      {
         m_btnAdd.addEventListener("click",OnBtnAddClicked);
         m_btnDel.addEventListener("click",OnBtnDelClicked);
         m_mcSoul.addEventListener("click",OnBtnAddClicked);
      }
      
      public function update() : void
      {
         m_mcName.gotoAndStop(m_iIndex);
         m_mcIcon.gotoAndStop(m_iIndex);
         var _loc1_:SoulTreasureSearchData = SoulTreasureControl.getInstance.getSearch(m_iIndex);
         if(_loc1_ == null)
         {
            m_mcHead.visible = false;
            m_btnDel.visible = false;
            m_btnAdd.visible = true;
            m_txtStatus.text = "请放入武魂进行探寻";
         }
         else
         {
            m_mcHead.visible = true;
            m_btnDel.visible = true;
            m_btnAdd.visible = false;
            m_txtStatus.text = "...寻宝中...";
            m_mcHead.setItemID(_loc1_.itemID);
         }
      }
      
      private function OnBtnAddClicked(param1:MouseEvent) : void
      {
         var _loc4_:String = null;
         var _loc3_:PromptMsgCanCallBack = null;
         if(SEARCH_GP_NEED[m_iIndex - 1] != 0 && (GameData.me.vipLevel < SEARCH_GP_NEED[m_iIndex - 1] || GameData.me.vipStatus != 1))
         {
            _loc4_ = "此地图必须要" + SEARCH_GP_NEED[m_iIndex - 1] + "级GP才可以进行搜寻";
            _loc3_ = new PromptMsgCanCallBack(_loc4_,"系统提示",3);
            _loc3_.yesLabel = "确认";
            PromptWindowControl.getInstance().prompt(_loc3_);
            return;
         }
         var _loc5_:Array = GameData.g_goodsList.getSoulItemsForSearch(m_iIndex * 10);
         var _loc2_:SoulTreasureSearchData = SoulTreasureControl.getInstance.getSearch(m_iIndex);
         var _loc6_:String = _loc2_ ? _loc2_.itemID : "";
         this.openChooseSoulPanel();
         ChooseSoulPanel.getInstance().resetData(_loc5_,_loc6_);
         openChooseSoulPanel();
      }
      
      private function OnBtnDelClicked(param1:MouseEvent) : void
      {
         Send.sendSoulTreasureSearch(m_iIndex,"");
      }
      
      private function openChooseSoulPanel() : void
      {
         ChooseSoulPanel.getInstance().x = 200;
         ChooseSoulPanel.getInstance().openChooseSoulPanel(selectSoul);
      }
      
      private function selectSoul(param1:PropBaseData) : void
      {
         var _loc4_:* = null;
         var _loc3_:* = null;
         var _loc2_:int = m_iIndex * 10;
         if(param1.lockState == 2 || param1.lockState2 != 0 || param1.lockState3 != 0 || param1.practiceLock == 1)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("物品已经被锁定了!");
            return;
         }
         if(param1.soulBallLv < _loc2_)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("此地图必须要" + _loc2_ + "级以上的武魂去搜寻");
            return;
         }
         if(SEARCH_GP_NEED[m_iIndex - 1] != 0 && (GameData.me.vipLevel < SEARCH_GP_NEED[m_iIndex - 1] || GameData.me.vipStatus != 1))
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("此地图必须要" + SEARCH_GP_NEED[m_iIndex - 1] + "级GP才可以进行搜寻");
            return;
         }
         ChooseSoulPanel.getInstance().hide();
         Send.sendSoulTreasureSearch(m_iIndex,param1.specId);
      }
   }
}


package ui.soul.soulInfo.weaponSoul.soulTreasure
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulTreasureBaseXmlData;
   import data.soul.SoulTreasureTransXmlData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.mallActivity.MallMainViewControl;
   import net.protocol.soul.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.soul.soulInfo.weaponSoul.SoulTreasureControl;
   import ui.soul.soulInfo.weaponSoul.SoulTreasurePanel;
   import uiComponent.F_displayPlugin;
   import uiComponent.grid.F_GridPack;
   import uiComponent.text.F_label;
   
   public class SoulTreasureMakePanel extends F_displayPlugin
   {
      
      private var m_mcMainView:MovieClip;
      
      private var m_kParent:SoulTreasurePanel;
      
      private var m_txtSmeltValue:F_label;
      
      private var m_gridFrom:F_GridPack;
      
      private var m_gridTo:F_GridPack;
      
      private var m_txtSmeltNeed:F_label;
      
      private var m_btnMakeTreasure:SimpleButton;
      
      private var m_strUid:String;
      
      public function SoulTreasureMakePanel(param1:MovieClip, param2:SoulTreasurePanel)
      {
         super(param1);
         m_mcMainView = param1;
         m_kParent = param2;
         InitUI();
         RegisterEvent();
      }
      
      private function InitUI() : void
      {
         m_txtSmeltValue = new F_label(m_mcMainView["fla_textSmeltValue"]);
         m_gridFrom = new F_GridPack(1,m_mcMainView["fla_mcFrom"]);
         m_gridFrom.lock = false;
         m_gridTo = new F_GridPack(2,m_mcMainView["fla_mcTo"]);
         m_gridTo.lock = false;
         m_gridFrom.funClcik = OnGridFromClicked;
         m_txtSmeltNeed = new F_label(m_mcMainView["fla_textSmeltNeed"]);
         m_btnMakeTreasure = m_mcMainView["fla_btnMake"];
      }
      
      private function RegisterEvent() : void
      {
         m_btnMakeTreasure.addEventListener("click",OnBtnMakeTreasureClicked);
      }
      
      public function Update() : void
      {
         var _loc1_:PropBaseData = null;
         if(m_strUid)
         {
            _loc1_ = GameData.g_goodsList.getItem(m_strUid);
            AddMake(_loc1_);
         }
         else
         {
            DelMake();
         }
         m_txtSmeltValue.text = String(SoulTreasureControl.getInstance.smeltValue);
      }
      
      public function AddMake(param1:PropBaseData) : Boolean
      {
         if(m_strUid)
         {
            DelMake();
         }
         m_strUid = param1.specId;
         m_gridFrom.addOrUpdateIcon(param1,6,true);
         var _loc3_:PropBaseData = GameData.g_propList.getProp(param1.itemId);
         _loc3_.treasureLevel = param1.treasureLevel + 1;
         m_gridTo.addOrUpdateIcon(_loc3_,6,true);
         var _loc2_:SoulTreasureTransXmlData = SoulModel.getInstance().getSoulTreasureTrans().getValue(param1.treasureLevel);
         var _loc4_:SoulTreasureBaseXmlData = SoulModel.getInstance().getSoulTreasureBase().getValue(param1.itemId);
         m_txtSmeltNeed.text = String(_loc2_.getLevelUp(_loc4_.Quality));
         return true;
      }
      
      public function DelMake() : void
      {
         m_kParent.UnSelectedItem(m_strUid);
         m_gridFrom.removeIcon();
         m_gridTo.removeIcon();
         m_strUid = null;
         m_txtSmeltNeed.text = "";
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         DelMake();
      }
      
      private function OnBtnMakeTreasureClicked(param1:MouseEvent) : void
      {
         var _loc6_:String = null;
         var _loc5_:PromptMsgCanCallBack = null;
         if(m_strUid == null)
         {
            return;
         }
         var _loc3_:PropBaseData = GameData.g_goodsList.getItem(m_strUid);
         var _loc2_:SoulTreasureTransXmlData = SoulModel.getInstance().getSoulTreasureTrans().getValue(_loc3_.treasureLevel);
         var _loc4_:SoulTreasureBaseXmlData = SoulModel.getInstance().getSoulTreasureBase().getValue(_loc3_.itemId);
         if(SoulTreasureControl.getInstance.smeltValue < _loc2_.getLevelUp(_loc4_.Quality))
         {
            _loc6_ = "熔炼值不足!";
            _loc5_ = new PromptMsgCanCallBack(_loc6_,"系统提示",4);
            _loc5_.yesLabel = "商城逛逛";
            _loc5_.noLabel = "确认";
            _loc5_.yesCallBack = OpenMall;
            PromptWindowControl.getInstance().prompt(_loc5_);
            return;
         }
         Send.levelUpSoulTreasure(m_strUid);
         if(_loc3_.treasureLevel >= 9)
         {
            DelMake();
         }
      }
      
      private function OpenMall() : void
      {
         MallMainViewControl.getInstance().openToTab(2,4);
      }
      
      private function OnGridFromClicked(param1:int, param2:int) : void
      {
         DelMake();
      }
   }
}


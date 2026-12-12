package ui.soul.soulInfo.weaponSoul.soulTreasure
{
   import control.data.DataBackpackControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulTreasureBaseXmlData;
   import data.soul.SoulTreasureGodXmlData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.mallActivity.MallMainViewControl;
   import net.protocol.soul.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.soul.soulInfo.weaponSoul.SoulTreasurePanel;
   import uiComponent.F_displayPlugin;
   import uiComponent.grid.F_GridPack;
   
   public class SoulTreasureGodTreasurePanle extends F_displayPlugin
   {
      
      private var m_mcMainView:MovieClip;
      
      private var m_kParent:SoulTreasurePanel;
      
      private var m_gridFrom:F_GridPack;
      
      private var m_gridMaterial:F_GridPack;
      
      private var m_gridTo:F_GridPack;
      
      private var m_btnMake:SimpleButton;
      
      private var m_propFrom:PropBaseData;
      
      public function SoulTreasureGodTreasurePanle(param1:MovieClip, param2:SoulTreasurePanel)
      {
         super(param1);
         m_mcMainView = param1;
         m_kParent = param2;
         m_propFrom = null;
         InitUI();
         RegisterEvent();
      }
      
      private function InitUI() : void
      {
         m_gridFrom = new F_GridPack(1,m_mcMainView["fla_mcFrom"]);
         m_gridFrom.lock = false;
         m_gridFrom.funClcik = OnGridClicked;
         m_gridMaterial = new F_GridPack(2,m_mcMainView["fla_mcMaterial"]);
         m_gridMaterial.lock = false;
         m_gridTo = new F_GridPack(3,m_mcMainView["fla_mcTo"]);
         m_gridTo.lock = false;
         m_btnMake = m_mcMainView["fla_btnMake"];
      }
      
      private function RegisterEvent() : void
      {
         m_btnMake.addEventListener("click",OnBtnMakeClicked);
      }
      
      public function Update() : void
      {
         var _loc6_:SoulTreasureBaseXmlData = null;
         var _loc3_:SoulTreasureGodXmlData = null;
         var _loc5_:Array = null;
         var _loc4_:PropBaseData = null;
         var _loc1_:int = 0;
         var _loc2_:PropBaseData = null;
         if(m_propFrom)
         {
            m_gridFrom.addOrUpdateIcon(m_propFrom,6,true);
            _loc6_ = SoulModel.getInstance().getSoulTreasureBase().getValue(m_propFrom.itemId);
            _loc3_ = SoulModel.getInstance().getSoulTreasureGod().getValue(_loc6_.Position);
            _loc5_ = _loc3_.Material[0];
            _loc4_ = GameData.g_propList.getProp(_loc5_[0]);
            _loc4_.curHeapNum = _loc5_[1];
            m_gridMaterial.addOrUpdateIcon(_loc4_,6,true);
            _loc1_ = int(SoulTreasureDefine.SOUL_TREASURE_GOD_ID[_loc6_.Position - 1]);
            _loc2_ = GameData.g_propList.getProp(_loc1_);
            _loc2_.treasureLevel = 10;
            m_gridTo.addOrUpdateIcon(_loc2_,6,true);
         }
         else
         {
            m_gridFrom.removeIcon();
            m_gridMaterial.removeIcon();
            m_gridTo.removeIcon();
         }
      }
      
      public function setFromItem(param1:PropBaseData) : Boolean
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         var _loc4_:SoulTreasureBaseXmlData = SoulModel.getInstance().getSoulTreasureBase().getValue(param1.itemId);
         if(_loc4_ == null || _loc4_.Quality != 5 || param1.treasureLevel != 10)
         {
            _loc3_ = "只有100级橙色品质的异宝才能进行极品打造";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",3);
            _loc2_.yesLabel = "确认";
            PromptWindowControl.getInstance().prompt(_loc2_);
            return false;
         }
         if(m_propFrom)
         {
            m_kParent.UnSelectedItem(m_propFrom.specId);
            m_propFrom = null;
         }
         m_propFrom = param1;
         Update();
         return true;
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         m_propFrom = null;
      }
      
      private function OnBtnMakeClicked(param1:MouseEvent) : void
      {
         var _loc5_:String = null;
         var _loc4_:PromptMsgCanCallBack = null;
         var _loc6_:PropBaseData = null;
         if(m_propFrom == null)
         {
            _loc5_ = "请放入异宝到打造框";
            _loc4_ = new PromptMsgCanCallBack(_loc5_,"系统提示",3);
            _loc4_.yesLabel = "确认";
            PromptWindowControl.getInstance().prompt(_loc4_);
            return;
         }
         var _loc7_:SoulTreasureBaseXmlData = SoulModel.getInstance().getSoulTreasureBase().getValue(m_propFrom.itemId);
         var _loc3_:SoulTreasureGodXmlData = SoulModel.getInstance().getSoulTreasureGod().getValue(_loc7_.Position);
         for each(var _loc2_:Array in _loc3_.Material)
         {
            if(DataBackpackControl.getInstance().getCountBySubType(_loc2_[0]) < _loc2_[1])
            {
               _loc5_ = "缺少材料";
               _loc4_ = new PromptMsgCanCallBack(_loc5_,"系统提示",4);
               _loc4_.yesLabel = "商城逛逛";
               _loc4_.noLabel = "确认";
               _loc4_.yesCallBack = OpenMall;
               _loc6_ = GameData.g_propList.getProp(_loc2_[0]);
               _loc6_.curHeapNum = _loc2_[1];
               _loc4_.pustProp(_loc6_);
               PromptWindowControl.getInstance().prompt(_loc4_);
               return;
            }
         }
         Send.makeGodSoulTreasure(m_propFrom.specId);
         m_propFrom = null;
      }
      
      private function OpenMall() : void
      {
         MallMainViewControl.getInstance().openToTab(2,4);
      }
      
      private function OnGridClicked(param1:int, param2:int) : void
      {
         DelMake();
      }
      
      public function DelMake() : void
      {
         m_kParent.UnSelectedItem(m_propFrom.specId);
         m_propFrom = null;
         Update();
      }
   }
}


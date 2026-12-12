package func.sportGameThird.ui
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.handBook.chooseSoul.ChooseSoulPanel;
   import func.sportGameThird.SportGameThirdControl;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.grid.F_absGridSoulByUID;
   import wx.core.UIComponent;
   
   public class SportGameItemChooseSoul extends CommonSubUI
   {
      
      private var m_mcSoul:MovieClip;
      
      private var m_mcHead:F_absGridSoulByUID;
      
      private var m_btnAdd:SimpleButton;
      
      private var m_btnDel:SimpleButton;
      
      private var m_mcProgress:MovieClip;
      
      public function SportGameItemChooseSoul(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mcSoul = m_content["fla_mcSoul"];
         m_mcHead = new F_absGridSoulByUID(m_mcSoul["fla_mcHead"]);
         m_btnAdd = m_mcSoul["fla_btnAdd"];
         m_btnDel = m_mcSoul["fla_btnDel"];
         m_mcHead.visible = false;
         try
         {
            m_btnDel.visible = false;
            m_btnAdd.visible = true;
         }
         catch(error:Error)
         {
            m_mcProgress = null;
         }
         try
         {
            m_mcProgress = m_content["fla_mcProgress"]["fla_mcBar"];
         }
         catch(error:Error)
         {
         }
         RegisterEvent();
      }
      
      public function setItemId(param1:String) : void
      {
         m_mcHead.visible = param1 != "";
         m_mcHead.setItemID(param1);
      }
      
      public function setHp(param1:int, param2:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = -60;
         var _loc5_:int = 3;
         if(m_mcProgress)
         {
            _loc4_ = _loc3_ + Math.floor((_loc5_ - _loc3_) * param1 / param2);
            m_mcProgress.x = _loc4_;
         }
      }
      
      private function RegisterEvent() : void
      {
         try
         {
            m_btnAdd.addEventListener("click",OnBtnAddClicked);
            m_btnDel.addEventListener("click",OnBtnDelClicked);
         }
         catch(error:Error)
         {
         }
      }
      
      private function openChooseSoulPanel() : void
      {
         ChooseSoulPanel.getInstance().x = 200;
         ChooseSoulPanel.getInstance().openChooseSoulPanel(selectSoul);
      }
      
      private function selectSoul(param1:PropBaseData) : void
      {
         if(param1)
         {
            m_mcHead.visible = true;
            m_mcHead.setItemID(param1.specId);
            try
            {
               m_btnAdd.visible = false;
               m_btnDel.visible = true;
            }
            catch(error:Error)
            {
            }
            SportGameThirdControl.getInstance().dataChiBi.selectArr[m_uiIndex] = param1.specId;
            ChooseSoulPanel.getInstance().hide();
         }
      }
      
      private function OnBtnAddClicked(param1:MouseEvent) : void
      {
         var ev:MouseEvent = param1;
         var blockFunc:* = function(param1:PropBaseData):Boolean
         {
            var _loc2_:Array = SportGameThirdControl.getInstance().dataChiBi.selectArr;
            if(_loc2_.indexOf(param1.specId) != -1)
            {
               return true;
            }
            return false;
         };
         var _arr:Array = GameData.g_goodsList.getSoulItemsForChiBi(blockFunc);
         var _selectedSpecId:String = m_mcHead.curProp == null ? "" : m_mcHead.curProp.specId;
         this.openChooseSoulPanel();
         ChooseSoulPanel.getInstance().resetData(_arr,_selectedSpecId);
         openChooseSoulPanel();
      }
      
      private function OnBtnDelClicked(param1:MouseEvent) : void
      {
         m_mcHead.visible = false;
         try
         {
            m_btnAdd.visible = true;
            m_btnDel.visible = false;
         }
         catch(error:Error)
         {
         }
         SportGameThirdControl.getInstance().dataChiBi.selectArr[m_uiIndex] = "";
         m_mcHead.setItemID("");
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
      }
   }
}


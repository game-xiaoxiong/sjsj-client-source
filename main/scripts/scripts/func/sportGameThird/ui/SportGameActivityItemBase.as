package func.sportGameThird.ui
{
   import cfg.Global;
   import control.TimeManage;
   import control.load.ResetBitmap;
   import event.LocalEvent;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import func.sportGameThird.data.SportGameActivityConfigData;
   import func.sportGameThird.data.SportGameActivityConfigDataItem;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.text.F_label;
   import utils.CommonUtils;
   import wx.core.UIComponent;
   
   public class SportGameActivityItemBase extends CommonSubUI
   {
      
      private var m_mcName:MovieClip;
      
      private var m_txtTime:F_label;
      
      private var m_txtCondition:F_label;
      
      private var m_mcActive:MovieClip;
      
      private var m_txtCountDown:F_label;
      
      private var m_dataItem:SportGameActivityConfigDataItem;
      
      private var m_iShowIdx:int;
      
      public function SportGameActivityItemBase(param1:DisplayObjectContainer, param2:UIComponent, param3:int, param4:int)
      {
         m_iShowIdx = param4;
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mcName = m_content["fla_mcName"];
         m_txtTime = new F_label(m_content["fla_txtTime"]);
         m_txtCondition = new F_label(m_content["fla_txtCondition"]);
         m_txtCountDown = new F_label(m_content["fla_txtLeave"]);
         m_txtTime.bold = true;
         m_txtCondition.bold = true;
         m_txtCountDown.text = "";
         m_mcActive = m_content["fla_mcActive"];
         m_mcActive.visible = false;
         readyToUpdate();
         Global.g_LocalEvents.addEventListener("UPDATE_ASSIST_FIGHT_CHANGE",onAssistFightChange);
      }
      
      private function onAssistFightChange(param1:LocalEvent) : void
      {
         if(m_dataItem)
         {
            m_txtTime.text = m_dataItem.openTime;
         }
      }
      
      public function startCountDown() : void
      {
         if(m_dataItem && m_dataItem.timeSectionArr.length > 0)
         {
            TimeManage.getInstance().add(1000,updateCountDown);
         }
      }
      
      public function endCountDown() : void
      {
         TimeManage.getInstance().remove(updateCountDown);
      }
      
      private function updateCountDown() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < m_dataItem.timeSectionArr.length)
         {
            _loc1_ = m_dataItem.timeSectionArr[_loc2_].calTimeOffset() / 1000;
            if(_loc1_ == 0)
            {
               m_txtCountDown.text = "";
               if(m_mcActive.visible == false)
               {
                  m_mcActive.visible = true;
               }
               break;
            }
            if(_loc1_ < 0)
            {
               if(m_mcActive.visible)
               {
                  m_mcActive.visible = false;
               }
               m_txtCountDown.text = "请等待 " + CommonUtils.getChangeTimeFormat(Math.abs(_loc1_),2,3);
               break;
            }
            _loc2_++;
         }
         if(_loc2_ == m_dataItem.timeSectionArr.length)
         {
            m_txtCountDown.text = "已结束请明天再来";
            if(m_mcActive.visible)
            {
               m_mcActive.visible = false;
            }
         }
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         m_dataItem = SportGameActivityConfigData.getInstance().getItem(m_iShowIdx);
         if(m_dataItem)
         {
            m_content.visible = true;
            m_txtTime.text = m_dataItem.openTime;
            m_txtCondition.text = m_dataItem.condition;
            m_mcName.addChild(new ResetBitmap(m_dataItem.pic));
         }
         else
         {
            m_content.visible = false;
         }
      }
      
      public function enableClick(param1:Boolean) : void
      {
         (m_content as MovieClip).buttonMode = param1;
      }
   }
}


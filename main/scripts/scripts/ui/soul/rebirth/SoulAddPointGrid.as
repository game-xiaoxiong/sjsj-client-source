package ui.soul.rebirth
{
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.prompt.PromptControl;
   import ui.soul.SoulControl;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class SoulAddPointGrid extends UIComponent
   {
      
      private static const MAX_ADD:int = 20;
      
      private var m_content:MovieClip;
      
      private var m_idx:int;
      
      private var m_txtPoint:F_label;
      
      private var m_txtAdd:F_label;
      
      private var m_btnAdd:SimpleButton;
      
      private var m_btnReduce:SimpleButton;
      
      private var m_soulData:SoulSlotData;
      
      private var m_point:int;
      
      private var m_addPoint:int;
      
      public function SoulAddPointGrid(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_idx = param2 + 100;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_txtPoint = new F_label(m_content["fla_txtPoint"] as TextField);
         m_txtAdd = new F_label(m_content["fla_txtAdd"] as TextField);
         m_btnAdd = m_content["fla_btnAdd"] as SimpleButton;
         m_btnReduce = m_content["fla_btnReduce"] as SimpleButton;
         m_btnAdd.addEventListener("click",onAddClick);
         m_btnReduce.addEventListener("click",onReduceClick);
      }
      
      private function onAddClick(param1:MouseEvent) : void
      {
         if(SoulControl.getInstance().cacheAddPoint >= m_soulData.ball.soulPoint)
         {
            PromptControl.getInstance().autoDestroyText("当前没有可分配的加点数");
            return;
         }
         if(m_addPoint + m_point >= 20)
         {
            PromptControl.getInstance().autoDestroyText("每种属性加点不能超过20点");
            return;
         }
         m_addPoint += 1;
         updateAddPoint(1);
      }
      
      private function onReduceClick(param1:MouseEvent) : void
      {
         if(m_addPoint > 0)
         {
            m_addPoint -= 1;
            updateAddPoint(-1);
         }
      }
      
      private function updateAddPoint(param1:int) : void
      {
         if(m_addPoint > 0)
         {
            m_txtAdd.text = "+" + m_addPoint;
         }
         else
         {
            m_txtAdd.text = "";
         }
         SoulControl.getInstance().updateCacheAddPointList(m_idx,param1);
      }
      
      public function setData() : void
      {
         m_soulData = SoulModel.getInstance().curShowSoul;
         var _loc1_:Array = m_soulData.ball.soulAddPointList;
         m_point = 0;
         m_addPoint = 0;
         if(_loc1_[m_idx])
         {
            m_point = _loc1_[m_idx];
         }
         m_txtPoint.text = m_point.toString();
         m_txtAdd.text = "";
      }
   }
}


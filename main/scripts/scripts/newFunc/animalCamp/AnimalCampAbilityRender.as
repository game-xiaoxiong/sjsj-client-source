package newFunc.animalCamp
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.activity.PromptMsgCanCallBack;
   import uiComponent.text.F_label;
   import wx.component.ItemRenderer;
   import wx.core.ISelectable;
   
   public class AnimalCampAbilityRender extends ItemRenderer implements ISelectable
   {
      
      private var m_achRender:MovieClip;
      
      private var m_textDec:F_label;
      
      private var m_select:MovieClip;
      
      private var m_selected:Boolean;
      
      private var selsctId:int;
      
      public function AnimalCampAbilityRender()
      {
         super();
         initUI();
      }
      
      private function initUI() : void
      {
         m_achRender = Global.g_ResourcesManager.getResForDisObj("SJ_ItemRender") as MovieClip;
         m_achRender.mouseChildren = false;
         m_achRender.doubleClickEnabled = true;
         m_textDec = new F_label(m_achRender["fla_textDec"]);
         m_select = m_achRender["fla_mcSelect"] as MovieClip;
         m_select.visible = false;
         mouseChildren = true;
         addElement(m_achRender);
         invalidateSize();
         initListener();
      }
      
      private function initListener() : void
      {
         m_achRender.addEventListener("mouseOver",onMouseOver);
         m_achRender.addEventListener("mouseOut",onMouseOut);
         m_achRender.addEventListener("doubleClick",onMouseClick);
      }
      
      private function removeListener() : void
      {
         m_achRender.removeEventListener("mouseOver",onMouseOver);
         m_achRender.removeEventListener("mouseOut",onMouseOut);
         m_achRender.removeEventListener("doubleClick",onMouseClick);
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         var _loc3_:String = "每日只可以选择一次更改能力，是否确认选择该能力？";
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc3_,"系统提示",2,onOk);
         _loc2_.yesLabel = "确认";
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      private function onOk() : void
      {
         AnimalCampSend.requestBeastSelsectAbility(selsctId);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         m_select.visible = true;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_select.visible = false;
      }
      
      override public function newInstance() : *
      {
         return new AnimalCampAbilityRender();
      }
      
      override public function get data() : Object
      {
         return m_achData;
      }
      
      override public function set data(param1:Object) : void
      {
         updateAchInfo(param1);
      }
      
      public function updateAchInfo(param1:Object) : void
      {
         m_textDec.text = param1["Desc"];
         selsctId = param1["Id"];
         if(AnimalCampDataControl.showTage == selsctId)
         {
            removeListener();
            m_achRender.buttonMode = false;
            m_select.visible = true;
            m_achRender.alpha = 0.6;
         }
         else
         {
            m_achRender.buttonMode = true;
            m_achRender.alpha = 1;
            initListener();
         }
      }
      
      override protected function measure() : void
      {
         super.measure();
         if(!m_achRender)
         {
            return;
         }
         measuredHeight = m_achRender.height - 1;
         measuredWidth = m_achRender.width;
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(!param1)
         {
            destroy();
         }
      }
      
      public function get selected() : Boolean
      {
         return m_selected;
      }
      
      public function set selected(param1:Boolean) : void
      {
         m_selected = param1;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         if(m_achRender.hasEventListener("mouseOver"))
         {
            removeListener();
         }
      }
   }
}


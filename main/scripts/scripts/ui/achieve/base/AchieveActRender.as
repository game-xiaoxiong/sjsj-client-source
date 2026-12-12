package ui.achieve.base
{
   import cfg.Global;
   import control.AchieveControl;
   import data.medal.MedalDegreeData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.base.XyTextButton;
   import uiComponent.text.F_label;
   import utils.LinkUtils;
   import wx.component.DataGroup;
   import wx.component.ItemRenderer;
   import wx.core.ISelectable;
   
   public class AchieveActRender extends ItemRenderer implements ISelectable
   {
      
      private var m_actRender:MovieClip;
      
      private var m_mask1:MovieClip;
      
      private var m_mask2:MovieClip;
      
      private var m_actData:MedalDegreeData;
      
      private var m_prevButton:XyTextButton;
      
      private var m_nextButton:XyTextButton;
      
      private var m_passDG:DataGroup;
      
      private var m_passId:int;
      
      private var m_name:F_label;
      
      private var m_degree:F_label;
      
      private var m_des:F_label;
      
      private var m_pro:F_label;
      
      private var m_timeArr:Array;
      
      private var m_desc:String;
      
      private var m_awardStr:String;
      
      private var m_award:Array;
      
      private var m_money:int;
      
      private var m_exp:int;
      
      private var m_leftTime:int;
      
      private var m_mapType:int;
      
      private var m_selected:Boolean;
      
      private var m_isOpen:int;
      
      private var m_btnGo:SimpleButton;
      
      public function AchieveActRender()
      {
         super();
         initUI();
      }
      
      override public function newInstance() : *
      {
         return new AchieveActRender();
      }
      
      private function initUI() : void
      {
         m_actRender = Global.g_ResourcesManager.getResForDisObj("SJ_ActRender") as MovieClip;
         m_name = new F_label(m_actRender["fla_textName"]);
         m_des = new F_label(m_actRender["fla_textDes"]);
         m_pro = new F_label(m_actRender["fla_textPro"]);
         m_degree = new F_label(m_actRender["fla_textDegree"]);
         m_actRender["fla_mcMask1"].visible = false;
         m_actRender["fla_mcMask2"].visible = false;
         m_btnGo = m_actRender["fla_btnGo"];
         mouseChildren = true;
         addElement(m_actRender);
         invalidateSize();
         initListener();
      }
      
      public function openInit() : void
      {
         initListener();
         initBackGround();
      }
      
      private function initBackGround() : void
      {
      }
      
      private function initListener() : void
      {
         m_actRender.addEventListener("mouseOver",onMouseOver);
         m_actRender.addEventListener("mouseOut",onMouseOut);
         m_actRender.addEventListener("click",onMouseClick);
         m_btnGo.addEventListener("click",goClick);
      }
      
      private function goClick(param1:MouseEvent) : void
      {
         LinkUtils.gotoTask(m_actData.goType,m_actData.goParam);
         AchieveControl.getInstance().closePanel();
      }
      
      private function removeListener() : void
      {
         m_actRender.removeEventListener("mouseOver",onMouseOver);
         m_actRender.removeEventListener("mouseOut",onMouseOut);
         m_actRender.removeEventListener("click",onMouseClick);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         m_actRender["fla_mcMask1"].visible = true;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_actRender["fla_mcMask1"].visible = false;
      }
      
      public function onMouseClick(param1:MouseEvent) : void
      {
         m_actRender["fla_mcMask2"].visible = true;
      }
      
      public function onOtherMouseClick(param1:LocalEvent) : void
      {
         m_actRender["fla_mcMask2"].visible = false;
      }
      
      public function updateActInfo(param1:MedalDegreeData) : void
      {
         m_name.text = param1.name ? param1.name : "没配置";
         m_des.text = param1.desc ? param1.desc : "没配置";
         m_name.textField.textColor = 3626531;
         if(param1.fin == 0)
         {
            m_pro.text = "已达成";
            m_pro.textField.textColor = 3394560;
         }
         else
         {
            m_pro.text = param1.proNow.toString() + " / " + param1.prog.toString();
            m_pro.textField.textColor = 9791301;
         }
         m_degree.text = param1.point.toString();
         if(param1.isSelected == true)
         {
            m_actRender["fla_mcMask2"].visible = true;
         }
         else
         {
            m_actRender["fla_mcMask2"].visible = false;
         }
      }
      
      override public function get data() : Object
      {
         return m_actData;
      }
      
      override public function set data(param1:Object) : void
      {
         m_actData = param1 as MedalDegreeData;
         updateActInfo(m_actData);
      }
      
      override protected function measure() : void
      {
         super.measure();
         if(!m_actRender)
         {
            return;
         }
         measuredHeight = m_actRender.height + 2;
         measuredWidth = m_actRender.width;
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
         removeListener();
      }
   }
}


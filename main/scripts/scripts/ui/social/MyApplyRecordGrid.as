package ui.social
{
   import data.PlayerData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.options.OptionsControl;
   import uiComponent.text.F_label;
   import utils.DateManage;
   import wx.core.UIComponent;
   
   public class MyApplyRecordGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_btnOP:SimpleButton;
      
      private var m_btnYes:SimpleButton;
      
      private var m_btnNo:SimpleButton;
      
      private var m_txtDesc:F_label;
      
      private var m_txtTime:F_label;
      
      private var m_mcBg:MovieClip;
      
      private var m_data:Array;
      
      public function MyApplyRecordGrid(param1:int, param2:MovieClip)
      {
         super();
         m_content = param2;
         m_index = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_txtDesc = new F_label(m_content["fla_txtDesc"]);
         m_txtDesc.textField.mouseEnabled = true;
         m_txtDesc.textField.selectable = false;
         m_txtDesc.textField.addEventListener("click",onLink);
         m_txtTime = new F_label(m_content["fla_txtTime"]);
         m_mcBg = m_content["fla_mcBG"] as MovieClip;
         m_mcBg.visible = this.m_index % 2 == 0;
         this.m_txtDesc.visible = false;
         this.m_txtTime.visible = false;
      }
      
      private function onLink(param1:MouseEvent) : void
      {
         var _loc2_:PlayerData = null;
         if(m_data)
         {
            _loc2_ = new PlayerData();
            _loc2_.id = m_data[0];
            _loc2_.name = m_data[1];
            OptionsControl.getInstance().showList(3,_loc2_);
         }
      }
      
      public function setData(param1:Array) : void
      {
         m_data = param1;
         if(param1)
         {
            switch(param1[2])
            {
               case 3:
                  _opString = "恋人";
                  break;
               case 4:
                  _opString = "挚友";
                  break;
               case 5:
                  _opString = "结拜";
                  break;
               default:
                  _opString = "未知";
            }
            this.m_txtDesc.htmlText = "你已向<u><a href=\'event:" + param1[0] + "_" + param1[1] + "\'><font color=\'#ff0000\'>" + param1[1] + "</font></a></u>申请建立<font color=\'#ff0000\'>" + _opString + "</font>关系";
            this.m_txtTime.text = DateManage.getInstance().getDateFull(new Date(param1[3] * 1000));
            this.m_txtDesc.visible = true;
            this.m_txtTime.visible = true;
         }
         else
         {
            this.m_txtDesc.visible = false;
            this.m_txtTime.visible = false;
         }
      }
   }
}


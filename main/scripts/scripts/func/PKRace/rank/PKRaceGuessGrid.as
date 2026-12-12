package func.PKRace.rank
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.pkWheel.Send;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   import utils.DateManage;
   import wx.core.UIComponent;
   
   public class PKRaceGuessGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_txt:F_label;
      
      private var m_btnWin:SimpleButton;
      
      private var m_mcWin:MovieClip;
      
      private var m_data:Array;
      
      private var m_index:int;
      
      private var m_group:int;
      
      public function PKRaceGuessGrid(param1:MovieClip, param2:int = 0)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_btnWin = m_content["fla_btnWin"] as SimpleButton;
         m_mcWin = m_content["fla_mcWined"];
         m_txt = new F_label(m_content["fla_txtCount"] as TextField);
         m_btnWin.addEventListener("click",onWinClick);
      }
      
      private function onWinClick(param1:MouseEvent) : void
      {
         if(m_data[3] == m_data[0])
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("已竞猜为胜者");
            return;
         }
         Send.sendPKWheelGuess(m_group,m_index,m_data[0]);
      }
      
      public function setData(param1:Array, param2:int, param3:int) : void
      {
         var _loc4_:int = 0;
         m_data = param1;
         m_index = param2;
         m_group = param3;
         this.m_content.visible = param1[0] > 0;
         m_txt.visible = param1[4] > 0;
         m_txt.text = param1[4] + "/" + param1[5] / 100 + "%";
         m_btnWin.visible = param1[3] == 0;
         m_mcWin.visible = param1[3] == param1[0];
         if(param1[3] == 0)
         {
            _loc4_ = DateManage.getInstance().getTime().time / 1000;
            m_btnWin.visible = _loc4_ < param1[2];
         }
      }
   }
}


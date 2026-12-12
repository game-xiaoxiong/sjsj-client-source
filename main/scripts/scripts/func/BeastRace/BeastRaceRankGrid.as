package func.BeastRace
{
   import data.PlayerData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.options.OptionsControl;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class BeastRaceRankGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_mcTopThree:MovieClip;
      
      private var m_txtRank:F_label;
      
      private var m_txtPlayerName:F_label;
      
      private var m_txtHighScore:F_label;
      
      private var m_txtCombo:F_label;
      
      private var m_type:int;
      
      private var m_data:Array;
      
      public function BeastRaceRankGrid(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_type = param2;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_mcTopThree = m_content["fla_mcRank"] as MovieClip;
         if(m_mcTopThree)
         {
            m_mcTopThree.stop();
            m_mcTopThree.visible = false;
         }
         m_txtRank = new F_label(m_content["fla_txtRank"] as TextField);
         m_txtPlayerName = new F_label(m_content["fla_txtName"] as TextField);
         m_txtPlayerName.textField.mouseEnabled = true;
         m_txtPlayerName.textField.selectable = false;
         m_txtPlayerName.textField.addEventListener("click",onShowOption);
         m_txtHighScore = new F_label(m_content["fla_txtScore"] as TextField);
         m_txtCombo = new F_label(m_content["fla_txtRate"] as TextField);
         m_content.visible = false;
      }
      
      private function onShowOption(param1:MouseEvent) : void
      {
         var _loc2_:PlayerData = null;
         if(m_data)
         {
            _loc2_ = new PlayerData();
            _loc2_.id = m_data[0];
            _loc2_.name = m_data[2];
            OptionsControl.getInstance().showList(3,_loc2_);
         }
      }
      
      public function setData(param1:Array, param2:int) : void
      {
         if(!param1)
         {
            m_content.visible = false;
            return;
         }
         m_data = param1;
         m_content.visible = true;
         if(param2 <= 3)
         {
            m_mcTopThree.visible = true;
            m_mcTopThree.gotoAndStop(param2);
         }
         else
         {
            m_mcTopThree.visible = false;
            m_txtRank.text = param2.toString();
         }
         m_txtHighScore.text = param1[3].toString();
         var _loc3_:Number = param1[4] / 100;
         m_txtCombo.text = _loc3_ + "%";
         m_txtRank.visible = param2 > 3;
         m_txtRank.text = param2.toString();
         m_txtPlayerName.htmlText = getPlayerLink(param1[2]);
      }
      
      private function getPlayerLink(param1:String) : String
      {
         var _loc2_:String = "<a href=\"event:" + ("0," + param1) + "\">";
         var _loc3_:String = "</a>";
         return _loc2_ + param1 + _loc3_;
      }
   }
}


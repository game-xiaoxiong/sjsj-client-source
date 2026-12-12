package func.PKRace.rank
{
   import data.GameData;
   import data.PlayerData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.options.OptionsControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class PKRaceRankGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_mcSelect:MovieClip;
      
      private var m_mcTopThree:MovieClip;
      
      private var m_txtRank:F_label;
      
      private var m_txtPlayerName:F_label;
      
      private var m_txtHighScore:F_label;
      
      private var m_txtCombo:F_label;
      
      private var m_type:int;
      
      private var m_data:Array;
      
      private var m_soulIcon:Vector.<F_absGrid>;
      
      public function PKRaceRankGrid(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_type = param2;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc1_:F_absGrid = null;
         m_mcSelect = m_content["fla_mcSelect"] as MovieClip;
         m_mcTopThree = m_content["fla_mcTopThree"] as MovieClip;
         if(m_mcTopThree)
         {
            m_mcTopThree.stop();
            m_mcTopThree.visible = false;
         }
         m_txtRank = new F_label(m_content["fla_txtRank"] as TextField);
         m_txtPlayerName = new F_label(m_content["fla_txtPlayerName"] as TextField);
         m_txtPlayerName.textField.mouseEnabled = true;
         m_txtPlayerName.textField.selectable = false;
         m_txtPlayerName.textField.addEventListener("click",onShowOption);
         m_txtHighScore = new F_label(m_content["fla_txtHighScore"] as TextField);
         m_txtCombo = new F_label(m_content["fla_txtCombo"] as TextField);
         m_content.visible = false;
         m_soulIcon = new Vector.<F_absGrid>();
         i = 0;
         while(i < 3)
         {
            if(m_content["fla_mcsoulIcon" + i])
            {
               _loc1_ = new F_absGrid(i,m_content["fla_mcsoulIcon" + i] as MovieClip);
               m_soulIcon.push(_loc1_);
            }
            i = Number(i) + 1;
         }
      }
      
      private function onShowOption(param1:MouseEvent) : void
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
      
      public function setData(param1:Array, param2:int) : void
      {
         var _loc8_:Array = null;
         var _loc6_:F_absGrid = null;
         var _loc4_:PropBaseData = null;
         var _loc7_:int = 0;
         var _loc5_:Array = null;
         var _loc9_:int = 0;
         var _loc3_:int = 0;
         if(!param1)
         {
            m_content.visible = false;
            return;
         }
         m_data = param1;
         m_content.visible = true;
         m_txtHighScore.text = param1[2].toString();
         m_txtCombo.text = param1[3].toString();
         m_txtRank.text = param2.toString();
         m_txtPlayerName.htmlText = getPlayerLink(param1[1]);
         if(param1.length > 4 && param1[4])
         {
            _loc8_ = (param1[4] as String).split(",");
            if(_loc8_ && _loc8_.length > 0)
            {
               _loc7_ = 0;
               while(_loc7_ < _loc8_.length)
               {
                  _loc5_ = (_loc8_[_loc7_] as String).split(":");
                  if(_loc5_ && _loc5_.length == 2)
                  {
                     _loc9_ = int(_loc5_[0]);
                     _loc3_ = int(_loc5_[1]);
                     _loc6_ = m_soulIcon[_loc7_];
                     _loc4_ = GameData.g_propList.getProp(_loc9_);
                     if(_loc4_)
                     {
                        _loc4_.quality = _loc3_;
                     }
                     _loc6_.addOrUpdateIcon(_loc4_);
                  }
                  _loc7_++;
               }
            }
         }
      }
      
      private function getPlayerLink(param1:String) : String
      {
         var _loc2_:String = "<a href=\"event:" + ("0," + param1) + "\">";
         var _loc3_:String = "</a>";
         return _loc2_ + param1 + _loc3_;
      }
   }
}


package func.PKRace.recordRank
{
   import data.GameData;
   import data.PlayerData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.options.OptionsControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class PKRaceRecordRankGrid extends UIComponent
   {
      
      private var m_view:MovieClip;
      
      private var m_txtName:F_label;
      
      private var m_mcSex:MovieClip;
      
      private var m_txtKill:F_label;
      
      private var m_mcRankBg:MovieClip;
      
      private var m_soulVec:Vector.<F_absGrid>;
      
      private var m_data:Object;
      
      public function PKRaceRecordRankGrid(param1:MovieClip)
      {
         super();
         m_view = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         m_txtName = new F_label(m_view["fla_txtPlayerName"]);
         m_txtKill = new F_label(m_view["fla_txtKillCount"]);
         m_mcSex = m_view["fla_mcSex"];
         if(m_mcSex)
         {
            m_mcSex.gotoAndStop(1);
         }
         m_mcRankBg = m_view["fla_mcRankBg"];
         if(m_mcRankBg)
         {
            m_mcRankBg.gotoAndStop(1);
         }
         m_txtName.textField.mouseEnabled = true;
         m_txtName.textField.selectable = false;
         m_txtName.textField.addEventListener("click",onShowOption);
         this.m_view.visible = false;
         m_soulVec = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_soulVec.push(new F_absGrid(_loc1_,this.m_view["fla_mcSoulGrid" + _loc1_]));
            _loc1_++;
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:PropBaseData = null;
         var _loc3_:int = 0;
         this.m_data = param1;
         if(this.m_data)
         {
            if(this.m_mcSex)
            {
               this.m_mcSex.gotoAndStop(param1.sex + 1);
            }
            if(this.m_mcRankBg)
            {
               this.m_mcRankBg.gotoAndStop(param1.rank);
            }
            this.m_txtKill.text = param1.kill.toString();
            this.m_txtName.htmlText = getPlayerLink(param1.name);
            this.m_view.visible = true;
         }
         else
         {
            this.m_view.visible = false;
         }
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            if(param1.soulList[_loc3_])
            {
               _loc2_ = GameData.g_propList.getProp(param1.soulList[_loc3_][0]);
               if(_loc2_)
               {
                  _loc2_.quality = param1.soulList[_loc3_][1];
               }
            }
            else
            {
               _loc2_ = null;
            }
            m_soulVec[_loc3_].addOrUpdateIcon(_loc2_);
            _loc3_++;
         }
      }
      
      private function getPlayerLink(param1:String) : String
      {
         var _loc2_:String = "<a href=\"event:" + ("0," + param1) + "\">";
         var _loc3_:String = "</a>";
         return _loc2_ + param1 + _loc3_;
      }
      
      private function onShowOption(param1:MouseEvent) : void
      {
         var _loc2_:PlayerData = null;
         if(m_data)
         {
            _loc2_ = new PlayerData();
            _loc2_.id = m_data.id;
            _loc2_.name = m_data.name;
            OptionsControl.getInstance().showList(3,_loc2_);
         }
      }
   }
}


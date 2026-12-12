package newFunc.beastWordMap
{
   import cfg.constCFG;
   import control.room.RoomControl;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import ui.room.Speed.SpeedRankData;
   import uiComponent.text.F_label;
   
   public class BeastSpeedTeamItem
   {
      
      private static const RANK_ARR_HUN:Array = ["","一百","二百","三百","四百","五百","六百","七百","八百","九百"];
      
      private static const RANK_ARR_TEN:Array = ["","十","二十","三十","四十","五十","六十","七十","八十","九十"];
      
      private static const RANK_ARR:Array = ["","一","二","三","四","五","六","七","八","九"];
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_playerInfo:Vector.<BeastSpeedRankItem>;
      
      private var m_mcFirstRank:MovieClip;
      
      private var m_textRankName:F_label;
      
      private var m_textPassTimeDescribe:F_label;
      
      private var m_textTime:F_label;
      
      public function BeastSpeedTeamItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initName();
      }
      
      private function initName() : void
      {
         var _loc2_:BeastSpeedRankItem = null;
         var _loc1_:int = 0;
         m_mcFirstRank = m_content["fla_mcFirstRank"] as MovieClip;
         m_textRankName = new F_label(m_content["fla_textRankName"] as TextField);
         m_textPassTimeDescribe = new F_label(m_content["fla_textPassTimeDescribe"] as TextField);
         m_textTime = new F_label(m_content["fla_textTime"] as TextField);
         m_playerInfo = new Vector.<BeastSpeedRankItem>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            _loc2_ = new BeastSpeedRankItem(m_content["fla_mcPlayer" + _loc1_] as MovieClip);
            m_playerInfo.push(_loc2_);
            _loc1_++;
         }
      }
      
      public function setData(param1:BeastSpeedRankData) : void
      {
         var _loc2_:int = 0;
         m_textRankName.text = "";
         m_textPassTimeDescribe.visible = false;
         if(param1 == null)
         {
            _loc2_ = 0;
            while(_loc2_ < 3)
            {
               m_playerInfo[_loc2_].setData(null);
               _loc2_++;
            }
            m_textTime.visible = false;
            m_content.visible = false;
         }
         else
         {
            m_content.visible = true;
            if(param1.rank == 1)
            {
               m_mcFirstRank.visible = true;
               m_textRankName.visible = false;
               m_textPassTimeDescribe.visible = false;
            }
            else if(param1.rank > 0)
            {
               m_mcFirstRank.visible = false;
               m_textRankName.visible = true;
               m_textRankName.text = "第" + param1.rank + "名";
               m_textPassTimeDescribe.visible = true;
            }
            _loc2_ = 0;
            while(_loc2_ < 3)
            {
               m_playerInfo[_loc2_].setData(param1.playerList[_loc2_]);
               _loc2_++;
            }
            m_textTime.visible = true;
            m_textTime.text = "" + int(param1.time / 60) + "分" + int(param1.time % 60) + "秒";
         }
      }
      
      private function updateName(param1:SpeedRankData) : void
      {
         var _loc2_:int = RoomControl.getInstance().stateData.roomType;
         if(constCFG.SPEED_COMPETE_ROOM_TYPE.indexOf(_loc2_) > 0)
         {
            if(param1 == null)
            {
               m_textRankName.text = "";
               m_textPassTimeDescribe.visible = false;
            }
            else
            {
               m_textRankName.text = param1.timeStr;
               m_textPassTimeDescribe.visible = true;
            }
         }
      }
   }
}


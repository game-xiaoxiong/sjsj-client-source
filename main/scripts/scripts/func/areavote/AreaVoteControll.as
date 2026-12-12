package func.areavote
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import net.protocol.areavote.AreaVoteSend;
   import net.protocol.arenapk.ArenaPKSend;
   import ui.topButton.TopButtonControl;
   import utils.DateManage;
   
   public class AreaVoteControll implements ITween
   {
      
      private static var m_instance:AreaVoteControll;
      
      private var m_deltaTime:int = 0;
      
      private var m_panle:AreaVotePanel;
      
      private var m_areaVoteRank:AreaVoteRanking;
      
      public var arenaData:Object;
      
      public var m_currentOpen:int;
      
      public var m_myRankId:int;
      
      public var m_winCountList:Array = [];
      
      public var m_areaRankingList:Array = [];
      
      public var m_weekBoxoxGetState:Array = [];
      
      public var m_rewardGetState:Array = [];
      
      public function AreaVoteControll()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         initCFG();
         TweenControl.getInstance().addTween(this);
      }
      
      public static function get instance() : AreaVoteControll
      {
         if(m_instance == null)
         {
            m_instance = new AreaVoteControll();
         }
         return m_instance;
      }
      
      private static function checkOpenWeekDay() : Boolean
      {
         var _loc2_:Date = DateManage.getInstance().getTime();
         var _loc1_:int = _loc2_.dayUTC;
         switch(_loc1_)
         {
            case 0:
            case 1:
            case 3:
            case 5:
               return true;
            default:
               return false;
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
      
      public function refresh(param1:int) : void
      {
         TopButtonControl.getInstance().removeDynamicButton(1052);
      }
      
      public function checkOpenTime() : Boolean
      {
         var _loc2_:Date = DateManage.getInstance().getTime();
         var _loc1_:String = _loc2_.fullYear + "/" + (_loc2_.monthUTC + 1) + "/" + _loc2_.date;
         var _loc3_:Boolean = !DateManage.getInstance().checkPassTimeByStr(_loc1_ + " 21:00:00");
         var _loc4_:Boolean = Boolean(DateManage.getInstance().checkPassTimeByStr(_loc1_ + " 22:00:00"));
         if(_loc3_ || _loc4_)
         {
            return false;
         }
         return true;
      }
      
      public function onOpenPanel() : void
      {
         if(m_panle == null)
         {
            m_panle = new AreaVotePanel();
         }
         if(!m_panle.isPopUp)
         {
            m_panle.show();
         }
         AreaVoteSend.sendAreaVoteData();
         ArenaPKSend.requestArenaPKData();
      }
      
      public function onUpdateData() : void
      {
         if(m_panle == null)
         {
            return;
         }
         m_panle.updateData();
      }
      
      public function onClosePanel() : void
      {
         if(m_panle == null)
         {
            return;
         }
         m_panle.hide();
      }
      
      public function openAreaVoteRankPanel() : void
      {
         if(!m_areaVoteRank)
         {
            m_areaVoteRank = new AreaVoteRanking();
         }
         if(!m_areaVoteRank.isPopUp)
         {
            m_areaVoteRank.show();
         }
         m_areaVoteRank.update();
         ArenaPKSend.requestAreaRankingData();
      }
      
      public function updateAreaVoteRankPanel() : void
      {
         if(m_areaVoteRank)
         {
            m_areaVoteRank.update();
         }
      }
      
      private function initCFG() : void
      {
         arenaData = Global.g_ResourcesManager.getResXMLObject("propArena");
      }
      
      public function getArenaDateBySoulNation(param1:*) : Object
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         for each(_loc2_ in arenaData)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["SoulNation"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
   }
}


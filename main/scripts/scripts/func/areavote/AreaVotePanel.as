package func.areavote
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.room.arena.ArenaController;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.window.F_window;
   
   public class AreaVotePanel extends F_window
   {
      
      private var m_rewardKillNum:Array = [15,9,7,5,3,0];
      
      private var m_Vecitems:Vector.<VoteAreaItem>;
      
      private var m_mcPriness:AreaVotePriness;
      
      private var m_vecRewards:Vector.<F_absGrid>;
      
      private var m_txtRewards:Vector.<MovieClip>;
      
      private var m_btnRank:F_button;
      
      private var m_rewardInfoArr:Array = [];
      
      public function AreaVotePanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_resourceList = ["AreaVoteUI"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_AreaVote_MainUI") as MovieClip;
         initPanel();
         super.createChildren();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         m_mcPriness.showOrHide();
         updateData();
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
      }
      
      private function initPanel() : void
      {
         var _loc4_:int = 0;
         var _loc5_:PropBaseData = null;
         var _loc1_:String = null;
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc6_:String = null;
         var _loc7_:Array = null;
         m_Vecitems = new Vector.<VoteAreaItem>();
         _loc4_ = 0;
         while(_loc4_ < 4)
         {
            m_Vecitems.push(new VoteAreaItem(m_mainView["fla_mcItem" + _loc4_],_loc4_ + 1));
            _loc4_++;
         }
         m_vecRewards = new Vector.<F_absGrid>();
         m_txtRewards = new Vector.<MovieClip>();
         _loc4_ = 0;
         while(_loc4_ < 7)
         {
            m_vecRewards.push(new F_absGrid(_loc4_,m_mainView["fla_mcRewardList"]["fla_mcReward" + _loc4_]));
            m_txtRewards.push(m_mainView["fla_mcRewardList"]["fla_txtReward" + _loc4_]);
            m_txtRewards[_loc4_].visible = false;
            if(_loc4_ == 5)
            {
               _loc5_ = GameData.g_propList.getProp(5);
               _loc5_.curHeapNum = 100;
               m_vecRewards[_loc4_].addOrUpdateIcon(_loc5_);
            }
            if(_loc4_ == 6)
            {
               _loc5_ = GameData.g_propList.getProp(30348);
               _loc5_.curHeapNum = 1;
               m_vecRewards[_loc4_].addOrUpdateIcon(_loc5_);
            }
            else
            {
               _loc1_ = ArenaController.instance.getRewardXMLStrByKillNum(m_rewardKillNum[_loc4_],"ChampionReward");
               _loc2_ = _loc1_.split(/,/);
               _loc3_ = int(_loc2_[0]);
               _loc6_ = ArenaController.instance.getRewardInfoXMLStr(_loc3_,"RewardList");
               _loc7_ = _loc6_.split(/,/);
               _loc5_ = GameData.g_propList.getProp(int(_loc7_[0]));
               if(_loc5_)
               {
                  _loc5_.curHeapNum = int(_loc7_[1]);
                  m_vecRewards[_loc4_].addOrUpdateIcon(_loc5_);
                  m_rewardInfoArr.push(int(_loc7_[0]));
               }
            }
            _loc4_++;
         }
         m_mcPriness = new AreaVotePriness(m_mainView["fla_mcPriness"]);
         m_btnRank = new F_button(m_mainView["fla_btnRank"]);
         m_btnRank.addEventListener("click",onclickRank);
      }
      
      private function onclickRank(param1:MouseEvent) : void
      {
         AreaVoteControll.instance.openAreaVoteRankPanel();
      }
      
      public function updateData() : void
      {
         var _loc2_:int = 0;
         if(!m_loadCompleted)
         {
            return;
         }
         for each(var _loc4_:VoteAreaItem in m_Vecitems)
         {
            _loc4_.updateData();
         }
         var _loc3_:Array = [];
         var _loc1_:Array = [];
         _loc3_ = AreaVoteControll.instance.m_weekBoxoxGetState;
         _loc1_ = AreaVoteControll.instance.m_rewardGetState;
         i = 0;
         while(i < m_rewardInfoArr.length)
         {
            _loc2_ = int(m_rewardInfoArr[i]);
            j = 0;
            while(j < _loc1_.length)
            {
               if(_loc2_ == _loc1_[j])
               {
                  m_txtRewards[i].visible = true;
               }
               j = Number(j) + 1;
            }
            i = Number(i) + 1;
         }
         x = 0;
         while(x < _loc3_.length)
         {
            if(_loc3_[x] == 30348)
            {
               m_txtRewards[6].visible = true;
            }
            x = Number(x) + 1;
         }
      }
   }
}


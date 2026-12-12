package func.dragonGame
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import uiComponent.grid.F_absGrid;
   import uiComponent.window.F_window;
   
   public class DragonGameReward extends F_window
   {
      
      private var m_vecReward:Vector.<F_absGrid>;
      
      public function DragonGameReward()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_resourceList = ["DragonGame"];
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:int = 0;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("DragonGame_RewardPanel_Mc") as MovieClip;
         m_vecReward = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            m_vecReward.push(new F_absGrid(_loc1_,m_mainView["fla_mcGrid" + _loc1_]));
            _loc1_++;
         }
         super.createChildren();
         updateData();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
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
      
      private function updateData() : void
      {
         var _loc1_:PropBaseData = null;
         if(DragonGameItemInfo.num > 0)
         {
            m_mainView["fla_textEgg"].text = "　≥1000积分奖励1个龙蛋,你的积分是" + DragonGameItemInfo.m_iScore + "\n今天最多还可获龙蛋" + DragonGameItemInfo.num + "个";
         }
         else
         {
            m_mainView["fla_textEgg"].text = "　≥1000积分奖励1个龙蛋,你的积分是" + DragonGameItemInfo.m_iScore + "\n今天积分已达上限";
         }
         if(DragonGameItemInfo.cardnum > 0)
         {
            _loc1_ = GameData.g_propList.getProp(DragonGameItemInfo.cardId);
            _loc1_.curHeapNum = DragonGameItemInfo.cardnum;
            m_vecReward[0].addOrUpdateIcon(_loc1_);
         }
         if(DragonGameItemInfo.eggnum > 0)
         {
            _loc1_ = GameData.g_propList.getProp(30056);
            _loc1_.curHeapNum = DragonGameItemInfo.eggnum;
            m_vecReward[1].addOrUpdateIcon(_loc1_);
            m_vecReward[1].visible = true;
         }
         else
         {
            m_vecReward[1].visible = false;
         }
      }
   }
}


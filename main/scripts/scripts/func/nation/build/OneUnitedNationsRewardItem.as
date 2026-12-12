package func.nation.build
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   
   public class OneUnitedNationsRewardItem extends F_absGrid
   {
      
      public var LotteryId:int;
      
      public var ItemData:PropBaseData;
      
      private var m_mcLock:MovieClip;
      
      private var m_mcSelect:MovieClip;
      
      private var m_tip:F_itemTip;
      
      private var m_lock:Boolean;
      
      private var m_select:Boolean;
      
      private var m_taskNum:int;
      
      public function OneUnitedNationsRewardItem(param1:int, param2:MovieClip)
      {
         super(param1,param2);
      }
      
      override protected function initUI() : void
      {
         super.initUI();
         m_mcLock = m_grid["fla_mcLock"];
         m_mcLock.visible = false;
         m_mcSelect = m_grid["fla_mcSelect"];
         m_mcSelect.visible = false;
         m_tip = new F_itemTip(m_mcLock);
      }
      
      public function set select(param1:Boolean) : void
      {
         if(m_lock)
         {
            return;
         }
         m_select = param1;
         m_mcSelect.visible = param1;
      }
      
      public function get select() : Boolean
      {
         return m_select;
      }
      
      public function set lock(param1:Boolean) : void
      {
         m_lock = param1;
         m_mcLock.visible = param1;
      }
      
      public function get lock() : Boolean
      {
         return m_lock;
      }
      
      public function set TaskNum(param1:int) : void
      {
         m_taskNum = param1;
         m_tip.tipContent = "完成" + m_taskNum + "个任务后解锁";
      }
      
      public function get TaskNum() : int
      {
         return m_taskNum;
      }
   }
}


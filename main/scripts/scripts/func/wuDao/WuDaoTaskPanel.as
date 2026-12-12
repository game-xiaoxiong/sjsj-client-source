package func.wuDao
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   
   public class WuDaoTaskPanel
   {
      
      private var m_mainView:MovieClip;
      
      private var m_btnGo:SimpleButton;
      
      private var m_btnRefresh:SimpleButton;
      
      private var m_page:int = 5;
      
      private var m_vecTask:Vector.<WuDaoTaskItem>;
      
      public function WuDaoTaskPanel(param1:MovieClip)
      {
         super();
         m_mainView = param1;
         initUI();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_mainView.visible = param1;
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_btnRefresh = m_mainView["fla_btnRefresh"];
         m_btnRefresh.visible = false;
         m_vecTask = new Vector.<WuDaoTaskItem>();
         _loc1_ = 0;
         while(_loc1_ < m_page)
         {
            m_vecTask.push(new WuDaoTaskItem(m_mainView["fla_taskItem" + _loc1_]));
            _loc1_++;
         }
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc1_:Object = null;
         if(!m_mainView)
         {
            return;
         }
         _loc2_ = 0;
         while(_loc2_ < m_page)
         {
            _loc3_ = WuDaoControl.getInstance().m_taskArr[_loc2_];
            if(_loc3_)
            {
               _loc1_ = WuDaoControl.getInstance().getTaskCFG(_loc3_[0]);
            }
            m_vecTask[_loc2_].update(_loc3_,_loc1_);
            _loc2_++;
         }
      }
   }
}


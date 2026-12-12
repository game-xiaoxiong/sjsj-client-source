package func.springSoulBack
{
   import cfg.Global;
   import flash.display.DisplayObject;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import utils.DisplayTool;
   
   public class QuestionBtnControl
   {
      
      private static var g_instance:QuestionBtnControl;
      
      private var m_btnList:Array = [];
      
      private var m_showBtn:DisplayObject;
      
      private var m_callback:Function;
      
      public function QuestionBtnControl()
      {
         super();
      }
      
      public static function getInstance() : QuestionBtnControl
      {
         if(!g_instance)
         {
            g_instance = new QuestionBtnControl();
         }
         return g_instance;
      }
      
      public function pushBtn(param1:SimpleButton, param2:Function, param3:Boolean = false) : void
      {
         if(param3)
         {
            m_btnList.push([param1,param2]);
         }
         else
         {
            m_btnList.splice(1,0,[param1,param2]);
         }
         this.showFirstBtn();
      }
      
      public function pushDispObj(param1:DisplayObject, param2:Function, param3:Boolean = false) : void
      {
         if(param3)
         {
            m_btnList.push([param1,param2]);
         }
         else
         {
            m_btnList.splice(1,0,[param1,param2]);
         }
         this.showFirstBtn();
      }
      
      private function showFirstBtn() : void
      {
         var _loc1_:Array = null;
         if(!m_showBtn && m_btnList.length > 0)
         {
            _loc1_ = m_btnList.shift();
            m_showBtn = _loc1_[0];
            m_showBtn.x = 765;
            m_showBtn.y = 449;
            m_callback = _loc1_[1];
            m_showBtn.addEventListener("click",onShowBtnClicked);
            Global.g_SceneManager.addChildToScene(m_showBtn,9);
         }
      }
      
      private function onShowBtnClicked(param1:MouseEvent) : void
      {
         m_showBtn.removeEventListener("click",onShowBtnClicked);
         Global.g_SceneManager.removeChildFromScene(m_showBtn,9);
         DisplayTool.stopMovieClip(m_showBtn);
         m_showBtn = null;
         if(m_callback != null)
         {
            m_callback();
         }
         showFirstBtn();
      }
      
      public function checkQuestionHasBtn(param1:SimpleButton) : Boolean
      {
         if(m_showBtn && m_showBtn == param1)
         {
            return true;
         }
         for each(var _loc2_:Array in m_btnList)
         {
            if(_loc2_ && _loc2_.length > 1)
            {
               if(_loc2_[0] == param1)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function removeBtn(param1:DisplayObject) : void
      {
         var _loc2_:int = 0;
         var _loc4_:Array = null;
         if(m_showBtn == param1)
         {
            m_showBtn.removeEventListener("click",onShowBtnClicked);
            Global.g_SceneManager.removeChildFromScene(m_showBtn,9);
            DisplayTool.stopMovieClip(m_showBtn);
            m_showBtn = null;
            showFirstBtn();
            return;
         }
         var _loc3_:int = int(m_btnList.length);
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            _loc4_ = m_btnList[_loc2_];
            if(_loc4_ && _loc4_.length > 1)
            {
               if(_loc4_[0] == param1)
               {
                  m_btnList.splice(_loc2_,1);
                  return;
               }
            }
            _loc2_++;
         }
      }
   }
}


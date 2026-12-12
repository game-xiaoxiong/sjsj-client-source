package control.catchCat
{
   import cfg.Global;
   import control.ICatchCat;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import module.AbsModule;
   import ui.prompt.PromptControl;
   
   public class CatchCatResControl extends AbsModule implements ICatchCat
   {
      
      private static var m_instance:CatchCatResControl;
      
      private var m_startLoad:Boolean;
      
      private var m_recordDic:Dictionary;
      
      public function CatchCatResControl()
      {
         super();
      }
      
      public static function getInstance() : CatchCatResControl
      {
         if(!m_instance)
         {
            m_instance = new CatchCatResControl();
         }
         return m_instance;
      }
      
      private function initModule() : void
      {
         m_startLoad = true;
         m_recordDic = new Dictionary();
         loadSwf("CatchCatResource");
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         for(var _loc1_:String in m_recordDic)
         {
            addRes(_loc1_,m_recordDic[_loc1_]);
            delete m_recordDic[_loc1_];
         }
      }
      
      public function pushObjectOnContainer(param1:int, param2:String, param3:DisplayObjectContainer, param4:Number = 0, param5:Number = 0, param6:int = -1) : void
      {
         if(!m_startLoad)
         {
            initModule();
         }
         var _loc7_:CatchCatResData = new CatchCatResData(param1,param2,param3,param4,param5,param6);
         if(!m_isComplete)
         {
            m_recordDic[param2] = _loc7_;
         }
         else
         {
            addRes(param2,_loc7_);
         }
      }
      
      private function addRes(param1:String, param2:CatchCatResData) : void
      {
         var _loc3_:MovieClip = Global.g_ResourcesManager.getResForDisObj(param1) as MovieClip;
         if(_loc3_)
         {
            if(param2.isTop)
            {
               param2.container.addChild(_loc3_);
            }
            else
            {
               param2.container.addChildAt(_loc3_,param2.index);
            }
            _loc3_.x = param2.x;
            _loc3_.y = param2.y;
            CatchCatModule.getInstance().pushMovieClip(param2.id,_loc3_);
         }
         else
         {
            PromptControl.getInstance().debugText("躲猫猫美术资源" + param1 + "不存在");
         }
      }
   }
}


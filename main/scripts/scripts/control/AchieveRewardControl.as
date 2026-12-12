package control
{
   import data.propData.PropBaseData;
   import module.ModuleWithProgressBar;
   import ui.PopUpControl;
   import ui.achieve.base.AchieveInfo;
   
   public class AchieveRewardControl extends ModuleWithProgressBar
   {
      
      private static var m_instance:AchieveRewardControl;
      
      private var m_achieveInfo:AchieveInfo;
      
      private var m_list:Array;
      
      private var m_callback:Function;
      
      private var m_time:int;
      
      public function AchieveRewardControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
         m_barType = 2;
      }
      
      public static function getInstance() : AchieveRewardControl
      {
         if(!m_instance)
         {
            m_instance = new AchieveRewardControl();
         }
         return m_instance;
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         m_achieveInfo = new AchieveInfo();
         openInfoPanel(m_list,m_callback,m_time);
      }
      
      public function openInfoPanel(param1:Array, param2:Function = null, param3:int = 9) : void
      {
         if(!m_achieveInfo)
         {
            m_list = param1;
            m_time = param3;
            m_callback = param2;
            loadSwf("Achieve_Prompt_Res",true);
            return;
         }
         if(!m_achieveInfo.isPopUp)
         {
            m_achieveInfo.openInit(param1,param2,param3);
            m_achieveInfo.move(360,182);
            PopUpControl.addPopUp(m_achieveInfo,null,true);
         }
      }
      
      public function openOneInfoPanel(param1:PropBaseData, param2:Function = null) : void
      {
         var _loc3_:Array = [];
         _loc3_.push(param1);
         openInfoPanel(_loc3_,param2);
      }
   }
}


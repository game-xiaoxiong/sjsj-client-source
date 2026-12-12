package module
{
   import cfg.Global;
   import control.IChatMessageControl;
   import control.mouse.IMouseControl;
   import data.IDataBackpackControl;
   import ui.backpack.IEnergyUseControl;
   import ui.loading.IFightLoading;
   import ui.mainUI.IMainUIControl;
   import ui.prompt.IHintTextControl;
   import ui.prompt.IPromptControl;
   
   public class StaticModule
   {
      
      public static var dataBackpackControl:IDataBackpackControl;
      
      public static var mouseControl:IMouseControl;
      
      public static var hintTextControl:IHintTextControl;
      
      public static var mainUIControl:IMainUIControl;
      
      public static var fightLoadingControl:IFightLoading;
      
      public static var chatMessageControl:IChatMessageControl;
      
      public static var BackPackModule:AbsModule;
      
      public static var energyUseModule:IEnergyUseControl;
      
      public static var name_HunterSoul:String = "sj_hunterSoul";
      
      public static var name_SoulPalace:String = "sj_soulPalace";
      
      public static var name_SkillLearn:String = "SkillLearn";
      
      public static var name_SoulLevelUp:String = "SoulLevelUp";
      
      public static var name_SoulCatch:String = "SoulCatch";
      
      public function StaticModule()
      {
         super();
      }
      
      public static function get promptControl() : IPromptControl
      {
         return Global.g_promptControl;
      }
      
      public static function set promptControl(param1:IPromptControl) : void
      {
         Global.g_promptControl = param1;
      }
   }
}


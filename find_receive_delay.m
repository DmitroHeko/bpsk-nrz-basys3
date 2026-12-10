mdl  = 'cosimulation';                       % model name
blk  = [mdl '/Error Rate Calculation'];

% find the parameter name of "Receive delay"
p     = get_param(blk, 'DialogParameters');
names = fieldnames(p);
prompts = cellfun(@(n) p.(n).Prompt, names, 'UniformOutput', false);
prm   = names{find(contains(prompts, 'Receive delay'), 1)};

Dvals = 0:6;
ber_D = zeros(size(Dvals));
for j = 1:numel(Dvals)
    set_param(blk, prm, num2str(Dvals(j)));  % set D
    out = sim(mdl);                          % run the simulation
    ber_D(j) = out.ErrorVec(end,1);          % BER
    fprintf('D = %d   BER = %.4f\n', Dvals(j), ber_D(j));
end
[~, j] = min(ber_D);
fprintf('best D = %d\n', Dvals(j));

function F = jain_index(R)
%JAIN_INDEX  Fairness index of the user rates (one allocation per row).
%   F = (sum_k R_k)^2 / (K * sum_k R_k^2),  1/K <= F <= 1.
%   F -> 1 when all users get nearly the same rate.
%   NOTE: the page only says "we define the fairness index as [4]" and
%   eq. (9) is not in the screenshots; Jain's index is the usual choice.
K = size(R, 2);
F = sum(R, 2).^2 ./ (K * sum(R.^2, 2));
end
